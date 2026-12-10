import 'dart:typed_data';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/features/borrowed%20books/providers/borrowed_book_providers.dart';
import 'package:librrr_management/features/members/controllers/member_utils.dart';
import 'package:librrr_management/features/members/providers/member_providers.dart'
    hide membersRepositoryProvider;
import 'package:librrr_management/features/members/widget/add_members.dart';
import 'package:librrr_management/features/members/pages/src_member_list.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';

class EditMemberScreen extends ConsumerStatefulWidget {
  final MemberClass memberEditDetails;
  const EditMemberScreen({
    super.key,
    required this.memberEditDetails,
  });

  @override
  ConsumerState<EditMemberScreen> createState() => _EditMemberScreenState();
}

class _EditMemberScreenState extends ConsumerState<EditMemberScreen> {
  final _formKey = GlobalKey<FormState>();

  Uint8List? eImageEdited;
  late TextEditingController eFirstName;
  late TextEditingController eLastName;
  late TextEditingController eAddress;
  late TextEditingController ePhoneNumber;
  late TextEditingController ePinCode;
  late TextEditingController ePlan;
  late TextEditingController eGender;
  late TextEditingController eJoinDate;
  late TextEditingController eExpireDate;
  late TextEditingController eMembersId;
  String booksperMonth = '';
  bool paymentCompleted = false;
  bool paymentSection = false;

  @override
  void initState() {
    super.initState();
    final member = widget.memberEditDetails;
    eImageEdited = member.profileImage;
    eFirstName = TextEditingController(text: member.mFirstName);
    eLastName = TextEditingController(text: member.mLastName);
    eAddress = TextEditingController(text: member.mAddress);
    ePhoneNumber = TextEditingController(text: member.mPhoneNumber);
    ePinCode = TextEditingController(text: member.mPincode);
    ePlan = TextEditingController(text: member.mPlan);
    eGender = TextEditingController(text: member.mGender);
    eJoinDate = TextEditingController(text: member.mJoinDate);
    eExpireDate = TextEditingController(text: member.mExpireDate);
    eMembersId = TextEditingController(text: member.mMembersId);
    booksperMonth = member.mBooksPerMonth;
  }

  @override
  void dispose() {
    eFirstName.dispose();
    eLastName.dispose();
    eAddress.dispose();
    ePhoneNumber.dispose();
    ePinCode.dispose();
    ePlan.dispose();
    eGender.dispose();
    eJoinDate.dispose();
    eExpireDate.dispose();
    eMembersId.dispose();
    super.dispose();
  }

  Future<void> _onUpdate() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final updatedMember = MemberClass(
      eImageEdited,
      eFirstName.text.trim(),
      eLastName.text.trim(),
      eAddress.text.trim(),
      ePinCode.text.trim(),
      ePhoneNumber.text.trim(),
      eGender.text.trim(),
      ePlan.text.trim(),
      eMembersId.text.trim(),
      eJoinDate.text.trim(),
      eExpireDate.text.trim(),
      booksperMonth,
    );

    final error = await ref
        .read(membersListProvider.notifier)
        .updateMember(widget.memberEditDetails, updatedMember);
    if (!mounted) return;

    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'Member updated successfully');
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const MemberList()));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Edit Member Details',
        navToBorrow: false,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: GestureDetector(
                          onTap: () async {
                            await MemberUtils.editMemberPickImage(
                              context: context,
                              currentImage: eImageEdited,
                              member: widget.memberEditDetails,
                              repository: ref.read(membersRepositoryProvider),
                              onImageUpdated: (newImage) {
                                setState(() => eImageEdited = newImage);
                              },
                            );
                          },
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                height: 112,
                                width: 112,
                                decoration: BoxDecoration(
                                  color: c.primaryContainer,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: c.outlineVariant, width: 1.5),
                                ),
                                child: eImageEdited != null
                                    ? ClipOval(
                                        child: Image.memory(
                                          eImageEdited!,
                                          fit: BoxFit.cover,
                                          height: 112,
                                          width: 112,
                                        ),
                                      )
                                    : Icon(Icons.person_outline_rounded,
                                        size: 46, color: c.onPrimaryContainer),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: c.primary,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: c.background, width: 2),
                                  ),
                                  child: Icon(Icons.edit_rounded,
                                      size: 16, color: c.onPrimary),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text('Personal Information',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: AllTextFormField(
                              controller: eFirstName,
                              label: 'First Name',
                              validator: (value) =>
                                  (value == null || value.isEmpty)
                                      ? 'Field is empty'
                                      : null,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AllTextFormField(
                              controller: eLastName,
                              label: 'Last Name',
                              validator: (value) =>
                                  (value == null || value.isEmpty)
                                      ? 'Field is empty'
                                      : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: eAddress,
                        label: 'Address',
                        validator: (value) => (value == null || value.isEmpty)
                            ? 'Field is empty'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: AllTextFormField(
                              controller: ePinCode,
                              label: 'Pincode',
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Field is empty';
                                }
                                if (value.length != 6) {
                                  return 'Pincode must be 6 digits';
                                }
                                if (int.tryParse(value) == null) {
                                  return 'Only numbers are accepted';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AllTextFormField(
                              controller: ePhoneNumber,
                              label: 'Phone Number',
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Field is empty';
                                }
                                if (value.length != 10) {
                                  return 'Phone number must be 10 digits';
                                }
                                if (int.tryParse(value) == null) {
                                  return 'Only numbers are accepted';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Text('Membership & System Info',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: ePlan,
                        label: 'Renew / Change Plan',
                        readOnly: true,
                        onTap: () async {
                          await MemberUtils.editMemberMembershipPlanSelection(
                            context: context,
                            planController: ePlan,
                            joinDateController: eJoinDate,
                            expireDateController: eExpireDate,
                            onCountSelected: (count) {
                              setState(() {
                                booksperMonth = count;
                                paymentSection = true;
                              });
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: eGender,
                        label: 'Gender',
                        readOnly: true,
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: eMembersId,
                        label: 'Member ID',
                        readOnly: true,
                        isMono: true,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: AllTextFormField(
                              controller: eJoinDate,
                              label: 'Joining Date',
                              readOnly: true,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AllTextFormField(
                              controller: eExpireDate,
                              label: 'Expiry Date',
                              readOnly: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (paymentCompleted)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: c.successContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle_outline_rounded,
                                  color: c.onSuccessContainer, size: 22),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  'Membership payment is now completed',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(color: c.onSuccessContainer),
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cancel'),
                            ),
                          ),
                          if (paymentSection && !paymentCompleted) ...[
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () async {
                                  bool cases =
                                      await bottomsheetforPayment(context);
                                  if (!mounted) return;
                                  if (cases) {
                                    setState(() {
                                      paymentCompleted = true;
                                    });
                                  }
                                },
                                child: const Text('Payment'),
                              ),
                            ),
                          ],
                          if (paymentCompleted) ...[
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _onUpdate,
                                child: const Text('Update'),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
