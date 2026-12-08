import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/localization/l10n_extension.dart';
import '../../../core/responsive/responsive_body.dart';
import '../../../core/widgets/app_dialogs.dart';
import '../../../core/widgets/curved_header.dart';
import '../../../core/widgets/info_row.dart';
import 'edit_profile_sheet.dart';
import 'profile_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _edit(BuildContext context, UserProfile current) async {
    final provider = context.read<ProfileProvider>();
    final result = await showModalBottomSheet<UserProfile>(
      context: context,
      isScrollControlled: true,
      builder: (_) => EditProfileSheet(initial: current),
    );
    if (result != null) await provider.update(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profile = context.watch<ProfileProvider>().profile;
    final topInset = MediaQuery.paddingOf(context).top + AppSpacing.sm;
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 44),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.bottomCenter,
            children: [
              SizedBox(
                width: double.infinity,
                child: CurvedHeader(
                  padding: EdgeInsets.only(top: topInset, bottom: 72),
                  child: const SizedBox.shrink(),
                ),
              ),
              Positioned(
                bottom: -44,
                child: CircleAvatar(
                  radius: 44,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: Text(
                      String.fromCharCode(profile.name.runes.first)
                          .toUpperCase(),
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InfoRow(label: l10n.fieldFullName, value: profile.name),
                      InfoRow(label: l10n.fieldEmail, value: profile.email),
                      InfoRow(label: l10n.fieldMobile, value: profile.phone),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: TextButton.icon(
                          icon: const Icon(Icons.edit_outlined),
                          onPressed: () => _edit(context, profile),
                          label: Text(l10n.editProfile),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              _Tile(Icons.event_available_outlined, l10n.myAppointments,
                  () => context.push('/appointments')),
              _Tile(Icons.track_changes, l10n.myApplications,
                  () => context.push('/tracking')),
              _Tile(Icons.settings_outlined, l10n.navSettings,
                  () => context.push('/settings')),
              _Tile(Icons.info_outline, l10n.aboutTitle,
                  () => showAboutDemoDialog(context)),
              _Tile(Icons.privacy_tip_outlined, l10n.privacyTitle,
                  () => showPrivacyDialog(context)),
              _Tile(Icons.logout, l10n.logoutReset,
                  () => confirmAndResetDemoData(context)),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.icon, this.label, this.onTap);

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: ListTile(
          leading: Icon(icon),
          title: Text(label),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      );
}
