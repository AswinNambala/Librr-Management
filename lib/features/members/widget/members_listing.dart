import 'package:material_ui/material_ui.dart';
import 'package:librrr_management/core/theme_class_notifier.dart';
import 'package:librrr_management/data/models/members/members_class.dart';
import 'package:librrr_management/features/members/pages/src_member_profile.dart';
import 'package:librrr_management/core/helpers/about_test_style.dart';
import 'package:librrr_management/core/helpers/menu_options.dart';

Widget membersBuildGridViewBuilder(
    BuildContext context, MemberClass data, int index) {
  final c = context.appColors;
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return Material(
    color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: c.outlineVariant),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        navigateTo(
          MemebersProfileScreen(memberDetails: data, membersKey: index),
          context,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: c.surfaceContainerHigh,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(15)),
              ),
              child: data.profileImage == null
                  ? Icon(Icons.person_outline_rounded,
                      size: 40, color: c.onSurfaceVariant)
                  : ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                      child: Image.memory(
                        data.profileImage!,
                        fit: BoxFit.cover,
                      ),
                    ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${data.mFirstName} ${data.mLastName}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    data.mMembersId,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.monoStyle.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class MembersListingSection extends StatefulWidget {
  final List<MemberClass> filteredMembers;
  const MembersListingSection({super.key, required this.filteredMembers});

  @override
  State<MembersListingSection> createState() => _MembersListingSectionState();
}

class _MembersListingSectionState extends State<MembersListingSection> {
  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: widget.filteredMembers.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final account = widget.filteredMembers[index];
        return Material(
          color: isDark ? c.surfaceContainerLow : c.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: c.outlineVariant),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              navigateTo(
                MemebersProfileScreen(
                    memberDetails: account, membersKey: index),
                context,
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: c.primaryContainer,
                    backgroundImage: account.profileImage != null
                        ? MemoryImage(account.profileImage!)
                        : null,
                    child: account.profileImage == null
                        ? Icon(Icons.person_outline_rounded,
                            color: c.onPrimaryContainer)
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${account.mFirstName} ${account.mLastName}'.trim(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Text(account.mMembersId, style: context.monoStyle),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: c.secondaryContainer,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                account.mPlan,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(color: c.onSecondaryContainer),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  MemberOptionsMenus(account: account, index: index),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
