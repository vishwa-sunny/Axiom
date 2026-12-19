import 'package:findmypool_client/findmypool_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/commute_format.dart';
import '../state/commute_controller.dart';
import '../theme/commute_theme.dart';
import '../widgets/status_badge.dart';

/// Demo Profile Selection screen.
///
/// Allows quick switching between sample driver and rider profiles during the
/// hackathon jury demo. Every profile is explicitly labeled "Demo profile" —
/// never "verified".
class ProfileSelectorScreen extends StatelessWidget {
  const ProfileSelectorScreen({
    super.key,
    required this.controller,
    this.popOnSelect = false,
  });

  final CommuteController controller;
  final bool popOnSelect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: popOnSelect ? AppBar(title: const Text('Switch Demo Profile')) : null,
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final profiles = controller.profiles;
          final activeId = controller.activeProfile?.id;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Demo Profiles',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: CommuteColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Switch between sample drivers and riders to demonstrate the full '
                'matching, request, acceptance, and streak reward workflow.',
                style: TextStyle(
                  fontSize: 13.5,
                  color: CommuteColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: CommuteColors.amberSoft,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: CommuteColors.amber.withValues(alpha: 0.4),
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFFB45309),
                      size: 18,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'All accounts below are sample demo profiles. No real student '
                        'verification is claimed, and exact home addresses are never shown.',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF78350F),
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              for (final profile in profiles) ...[
                _ProfileTile(
                  profile: profile,
                  isActive: profile.id == activeId,
                  onTap: () async {
                    await controller.selectProfile(profile);
                    if (context.mounted && popOnSelect) {
                      Navigator.of(context).pop();
                    }
                  },
                ),
                const SizedBox(height: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.profile,
    required this.isActive,
    required this.onTap,
  });

  final DemoProfile profile;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = CommuteFormat.parseHexColor(profile.accentHex);
    final roleLabel = switch (profile.roleMode) {
      UserRoleMode.driver => 'Driver',
      UserRoleMode.rider => 'Rider',
      UserRoleMode.both => 'Driver & Rider',
    };

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: isActive ? CommuteColors.teal : CommuteColors.border,
          width: isActive ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: accent.withValues(alpha: 0.16),
                child: Text(
                  profile.avatarInitials,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          profile.displayName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: CommuteColors.textPrimary,
                          ),
                        ),
                        const StatusBadge(
                          label: 'Demo profile',
                          tone: StatusTone.neutral,
                          compact: true,
                        ),
                        StatusBadge(
                          label: roleLabel,
                          tone: profile.roleMode == UserRoleMode.driver
                              ? StatusTone.indigo
                              : StatusTone.teal,
                          compact: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${profile.campusName} • ${profile.departmentLabel}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: CommuteColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      profile.bioNote,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: CommuteColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isActive
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: isActive ? CommuteColors.teal : CommuteColors.border,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
