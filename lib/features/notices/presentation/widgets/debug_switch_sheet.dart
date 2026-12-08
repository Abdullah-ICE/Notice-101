import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../viewmodels/notices_viewmodel.dart';

class DebugSwitchSheet extends ConsumerStatefulWidget {
  const DebugSwitchSheet({super.key});

  @override
  ConsumerState<DebugSwitchSheet> createState() => _DebugSwitchSheetState();
}

class _DebugSwitchSheetState extends ConsumerState<DebugSwitchSheet> {
  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTokens;
    final vm = ref.read(noticesViewModelProvider.notifier);
    final themeMode = ref.watch(themeModeProvider);
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            Theme.of(context).brightness == Brightness.dark);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: tokens.cardBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'debug_title'.tr(),
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: tokens.ink,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fail_next_load'.tr()),
              value: vm.debugFailNextLoadOnce,
              activeThumbColor: tokens.primaryAccent,
              onChanged: (val) {
                setState(() => vm.setDebugFailNextLoadOnce(val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fail_next_save'.tr()),
              value: vm.debugFailNextSaveOnce,
              activeThumbColor: tokens.primaryAccent,
              onChanged: (val) {
                setState(() => vm.setDebugFailNextSaveOnce(val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_fast_delay'.tr()),
              value: vm.debugUseFastDelay,
              activeThumbColor: tokens.primaryAccent,
              onChanged: (val) {
                setState(() => vm.setDebugUseFastDelay(val));
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_empty_response'.tr()),
              value: vm.debugSimulateEmpty,
              activeThumbColor: tokens.primaryAccent,
              onChanged: (val) {
                setState(() => vm.setDebugSimulateEmpty(val));
                Navigator.of(context).pop();
              },
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_theme'.tr()),
              value: isDark,
              activeThumbColor: tokens.primaryAccent,
              onChanged: (val) {
                ref
                    .read(themeModeProvider.notifier)
                    .setThemeMode(val ? ThemeMode.dark : ThemeMode.light);
              },
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('debug_language'.tr()),
              trailing: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'en', label: Text('EN')),
                  ButtonSegment(value: 'bn', label: Text('বাংলা')),
                ],
                selected: {context.locale.languageCode},
                onSelectionChanged: (selection) {
                  context.setLocale(Locale(selection.first));
                },
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  vm.resetAllReadFlags();
                },
                icon: const Icon(Icons.restart_alt_rounded, size: 18),
                label: Text('debug_reset_read_state'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
