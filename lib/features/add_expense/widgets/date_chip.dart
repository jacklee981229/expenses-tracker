import 'package:flutter/cupertino.dart' show CupertinoDatePickerMode;
import 'package:flutter/material.dart';

import '../../../core/constants/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/icon_registry.dart';
import '../../../shared/widgets/category_avatar.dart';
import '../../../shared/widgets/pressable.dart';
import '../../../shared/widgets/sheets.dart';

/// The expense date as a frosted pill on the amount box: `Today`,
/// `Yesterday`, or `09/22 Tue`. Tapping it opens a date wheel with Today and
/// Yesterday as one-tap shortcuts.
class DateChip extends StatelessWidget {
  const DateChip({
    super.key,
    required this.date,
    required this.today,
    required this.onChanged,
  });

  /// Local midnight of the chosen day.
  final DateTime date;
  final DateTime today;
  final ValueChanged<DateTime> onChanged;

  DateTime get _yesterday => DateTime(today.year, today.month, today.day - 1);

  @override
  Widget build(BuildContext context) {
    final label = date == today
        ? AppStrings.today
        : date == _yesterday
        ? AppStrings.yesterday
        : formatChipDate(date, today);

    return _Pill(
      semanticLabel: AppStrings.chooseDate,
      label: label,
      icon: UiIcons.calendar,
      onTap: () => _pick(context),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showDatePickerSheet(
      context,
      initial: date,
      shortcuts: [
        (AppStrings.today, today),
        (AppStrings.yesterday, _yesterday),
      ],
    );
    if (picked != null) onChanged(dateOnly(picked));
  }
}

/// The expense's time (`18:58`) as a pill like the date's, without an icon
/// to leave the note room. Tapping it opens a 24-hour time wheel.
class TimeChip extends StatelessWidget {
  const TimeChip({super.key, required this.time, required this.onChanged});

  final ClockTime time;
  final ValueChanged<ClockTime> onChanged;

  // The wheel and the formatter take a DateTime; its day is not used.
  DateTime get _value => DateTime(2000, 1, 1, time.hour, time.minute);

  @override
  Widget build(BuildContext context) {
    return _Pill(
      semanticLabel: AppStrings.chooseTime,
      label: formatTime(_value),
      onTap: () => _pick(context),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showDatePickerSheet(
      context,
      initial: _value,
      mode: CupertinoDatePickerMode.time,
    );
    if (picked != null) onChanged(clockOf(picked));
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.semanticLabel,
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String semanticLabel;
  final String label;
  final VoidCallback onTap;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final icon = this.icon;
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Pressable(
        onTap: onTap,
        pressedScale: 0.92,
        child: Container(
          height: AppSizes.inlineChipHeight,
          padding: EdgeInsets.only(
            left: icon == null ? AppSpacing.sm - 2 : AppSpacing.xs,
            right: AppSpacing.sm - 2,
          ),
          decoration: BoxDecoration(
            color: colors.heroChip,
            borderRadius: BorderRadius.circular(AppRadius.control),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                UiIcon(icon, size: AppSizes.labelIcon),
                const SizedBox(width: AppSpacing.xxs + 2),
              ],
              AnimatedSwitcher(
                duration: AppMotion.normal,
                child: Text(
                  label,
                  key: ValueKey(label),
                  style: AppTextStyles.subheadline.copyWith(
                    color: colors.onHero,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
