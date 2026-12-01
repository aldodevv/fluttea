import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/theme/extensions/app_chip_colors.dart';
import 'package:fluttea/core/widgets/chips/app_chip_style.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/chips/app_chip_style.dart';

class AppChip extends StatelessWidget {
  const new({
    super.key,
    required this.text,
    this.tone = AppChipTone.gray,
    this.variant = AppChipVariant.soft,
    this.size = AppChipSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.onTap,
    this.onDeleted,
    this.selected = false,
    this.style,
  });

  final String text;
  final AppChipTone tone;
  final AppChipVariant variant;
  final AppChipSize size;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final VoidCallback? onTap;
  final VoidCallback? onDeleted;
  final bool selected;
  final AppChipStyle? style;

  @override
  Widget build(BuildContext context) {
    final palette = _resolvePalette(context);
    final effectiveVariant = selected ? AppChipVariant.solid : variant;

    final (defaultBg, defaultFg, defaultBorder) = switch (effectiveVariant) {
      AppChipVariant.soft => (palette.background, palette.foreground, palette.border),
      AppChipVariant.solid => (
        palette.solidBackground,
        palette.solidForeground,
        palette.solidBackground,
      ),
      AppChipVariant.outlined => (
        context.colors.surface.withValues(alpha: 0),
        palette.foreground,
        palette.border,
      ),
    };

    final bgColor = style?.backgroundColor ?? defaultBg;
    final fgColor = style?.foregroundColor ?? defaultFg;
    final borderColor = style?.borderColor ?? defaultBorder;
    final borderWidth =
        style?.borderWidth ?? (effectiveVariant == AppChipVariant.outlined ? 1.2 : 1.0);
    final radius = style?.borderRadius ?? Radii.full;
    final gap = style?.spacing ?? Spacing.xs;

    final (defaultPadding, defaultTextStyle, defaultIconSize) = switch (size) {
      AppChipSize.small => (
        const EdgeInsets.symmetric(horizontal: Spacing.sm, vertical: Spacing.xs / 2),
        context.text.labelSmall,
        IconSizes.xs + 2,
      ),
      AppChipSize.medium => (
        const EdgeInsets.symmetric(horizontal: Spacing.sm + Spacing.xs, vertical: Spacing.xs + 2),
        context.text.labelMedium,
        IconSizes.sm,
      ),
      AppChipSize.large => (
        const EdgeInsets.symmetric(horizontal: Spacing.md, vertical: Spacing.sm),
        context.text.labelLarge,
        IconSizes.sm + 2,
      ),
    };

    final effectiveTextStyle = (style?.textStyle ?? defaultTextStyle)?.copyWith(
      color: style?.textStyle?.color ?? fgColor,
      fontWeight: style?.textStyle?.fontWeight ?? FontWeight.w600,
    );
    final iconSize = style?.iconSize ?? defaultIconSize;

    final chipBody = AnimatedContainer(
      duration: AppDurations.fast,
      padding: style?.padding ?? defaultPadding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: effectiveVariant == AppChipVariant.soft
              ? borderColor.withValues(alpha: 0.45)
              : borderColor,
          width: borderWidth,
        ),
      ),
      child: IconTheme(
        data: IconThemeData(color: fgColor, size: iconSize),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingIcon != null) ...[leadingIcon!, SizedBox(width: gap)],
            Flexible(
              child: Text(
                text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: effectiveTextStyle,
              ),
            ),
            if (trailingIcon != null) ...[SizedBox(width: gap), trailingIcon!],
            if (onDeleted != null) ...[
              SizedBox(width: gap),
              GestureDetector(
                onTap: onDeleted,
                child: Icon(Icons.close_rounded, size: iconSize, color: fgColor),
              ),
            ],
          ],
        ),
      ),
    );

    final interactive = onTap != null
        ? Material(
            color: bgColor.withValues(alpha: 0),
            borderRadius: BorderRadius.circular(radius),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(radius),
              child: chipBody,
            ),
          )
        : chipBody;

    return Semantics(button: onTap != null, selected: selected, label: text, child: interactive);
  }

  AppChipPalette _resolvePalette(BuildContext context) {
    final chips = context.chipColors;
    return switch (tone) {
      AppChipTone.gray => chips.gray,
      AppChipTone.yellow => chips.yellow,
      AppChipTone.green => chips.green,
      AppChipTone.blue => chips.blue,
      AppChipTone.red => chips.red,
      AppChipTone.orange => AppChipPalette(
        background: context.surfaceColors.accentSoft,
        foreground: context.colors.primary,
        border: context.colors.primary.withValues(alpha: 0),
        solidBackground: context.colors.primary,
        solidForeground: context.colors.onPrimary,
      ),
    };
  }
}
