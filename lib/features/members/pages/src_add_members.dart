import 'dart:typed_data';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/features/members/controllers/member_utils.dart';
import 'package:librrr_management/features/members/providers/member_providers.dart';
import 'package:librrr_management/features/members/widget/add_members.dart';
import 'package:librrr_management/features/members/pages/src_member_list.dart';
import 'package:librrr_management/core/helpers/all_text_form_field.dart';
import 'package:librrr_management/core/helpers/appbar_for_all.dart';
import 'package:librrr_management/core/helpers/snackbar_for_all.dart';

class AddMembersSCreen extends ConsumerStatefulWidget {
  const AddMembersSCreen({super.key});

  @override
  ConsumerState<AddMembersSCreen> createState() => _AddMembersSCreenState();
}

class _AddMembersSCreenState extends ConsumerState<AddMembersSCreen> {
  final _formKey = GlobalKey<FormState>();

  Uint8List? imageByte;
  final TextEditingController mFirstName = TextEditingController();
  final TextEditingController mLastName = TextEditingController();
  final TextEditingController mAddress = TextEditingController();
  final TextEditingController mPhoneNumber = TextEditingController();
  final TextEditingController mPinCode = TextEditingController();
  final TextEditingController mPlan = TextEditingController();
  final TextEditingController mGender = TextEditingController();
  final TextEditingController mJoinDate = TextEditingController();
  final TextEditingController mExpireDate = TextEditingController();
  final TextEditingController mMembersId = TextEditingController();
  String booksPerMonth = '';
  bool paymentCompleted = false;
  bool paymentSection = false;

  @override
  void dispose() {
    mFirstName.dispose();
    mLastName.dispose();
    mAddress.dispose();
    mPhoneNumber.dispose();
    mPinCode.dispose();
    mPlan.dispose();
    mGender.dispose();
    mJoinDate.dispose();
    mExpireDate.dispose();
    mMembersId.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    if (mPlan.text.trim().isEmpty || mMembersId.text.trim().isEmpty) {
      SnackBarForAll.showError(context, 'Select a membership plan');
      return;
    }
    if (!paymentCompleted) {
      SnackBarForAll.showError(context, 'Complete payment first');
      return;
    }

    final newMember = MemberClass(
      imageByte,
      mFirstName.text.trim(),
      mLastName.text.trim(),
      mAddress.text.trim(),
      mPinCode.text.trim(),
      mPhoneNumber.text.trim(),
      mGender.text.trim(),
      mPlan.text.trim(),
      mMembersId.text.trim(),
      mJoinDate.text.trim(),
      mExpireDate.text.trim(),
      booksPerMonth,
    );

    final error =
        await ref.read(membersListProvider.notifier).addMember(newMember);
    if (!mounted) return;

    if (error != null) {
      SnackBarForAll.showError(context, error);
      return;
    }

    SnackBarForAll.showSuccess(context, 'Member added successfully');
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      pageBuilder: (context, anim1, anim2) => const MemberList(),
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Scaffold(
      backgroundColor: c.background,
      appBar: const AppBarForAll(
        appBarTitle: 'Add Member',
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
                          onTap: () =>
                              MemberUtils.addMemberPickImage(context, (bytes) {
                            setState(() {
                              imageByte = bytes;
                            });
                          }),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 112,
                                height: 112,
                                decoration: BoxDecoration(
                                  color: c.primaryContainer,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: c.outlineVariant,
                                    width: 1.5,
                                  ),
                                ),
                                child: imageByte == null
                                    ? Icon(
                                        Icons.person_outline_rounded,
                                        size: 46,
                                        color: c.onPrimaryContainer,
                                      )
                                    : ClipOval(
                                        child: Image.memory(
                                          imageByte!,
                                          fit: BoxFit.cover,
                                          width: 112,
                                          height: 112,
                                        ),
                                      ),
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
                                  child: Icon(
                                    Icons.camera_alt_outlined,
                                    size: 16,
                                    color: c.onPrimary,
                                  ),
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
                              controller: mFirstName,
                              label: 'First Name',
                              hint: 'First name',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Field is empty';
                                }
                                if (value.length < 3) {
                                  return 'At least 3 characters required';
                                }
                                return null;
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AllTextFormField(
                              controller: mLastName,
                              label: 'Last Name',
                              hint: 'Last name',
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Field is empty';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: mGender,
                        label: 'Gender',
                        hint: 'Select gender',
                        readOnly: true,
                        onTap: () => addMemberSelectGender(context, (gender) {
                          setState(() {
                            mGender.text = gender;
                          });
                        }),
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: mPhoneNumber,
                        label: 'Phone Number',
                        hint: '10-digit mobile number',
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
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: mAddress,
                        label: 'Address',
                        hint: 'Full residential address',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Field is empty';
                          }
                          if (value.length < 3) {
                            return 'At least 3 characters required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: mPinCode,
                        label: 'Pincode',
                        hint: '6-digit pincode',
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
                      const SizedBox(height: 24),
                      Text('Membership Plan',
                          style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: mPlan,
                        label: 'Select Plan',
                        hint: 'Tap to choose a membership plan',
                        readOnly: true,
                        onTap: () =>
                            MemberUtils.addMemberMembershipPlanSelection(
                          context,
                          (plan, joinDate, expireDate, memberId, count) {
                            setState(() {
                              mPlan.text = plan;
                              mJoinDate.text = joinDate;
                              mExpireDate.text = expireDate;
                              mMembersId.text = memberId;
                              booksPerMonth = count;
                              paymentSection = true;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      AllTextFormField(
                        controller: mMembersId,
                        label: 'Member ID',
                        hint: 'Auto-generated',
                        readOnly: true,
                        isMono: true,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: AllTextFormField(
                              controller: mJoinDate,
                              label: 'Joining Date',
                              hint: 'Auto-filled',
                              readOnly: true,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AllTextFormField(
                              controller: mExpireDate,
                              label: 'Expiry Date',
                              hint: 'Auto-filled',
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
                                onPressed: _onSave,
                                child: const Text('Save'),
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
