import 'package:fluttea/core/constants/ui/icon_sizes.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/widgets/buttons/app_button_style.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/buttons/app_button_style.dart';

class AppButton extends StatelessWidget {
  const new({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.size = AppButtonSize.medium,
    this.icon,
    this.trailingIcon,
    this.isLoading = false,
    this.isFullWidth = false,
    this.textStyle,
    this.style,
    this.buttonStyle,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final Widget? icon;
  final Widget? trailingIcon;
  final bool isLoading;
  final bool isFullWidth;
  final TextStyle? textStyle;
  final AppButtonStyle? style;
  final ButtonStyle? buttonStyle;

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = switch (size) {
      AppButtonSize.small => 36.0,
      AppButtonSize.medium => 48.0,
      AppButtonSize.large => 56.0,
    };

    final defaultTextStyle = switch (size) {
      AppButtonSize.small => context.text.labelMedium,
      AppButtonSize.medium => context.text.labelLarge,
      AppButtonSize.large => context.text.titleMedium,
    };

    final iconSpacing = style?.iconSpacing ?? Spacing.sm;
    final effectiveIconSize = style?.iconSize ?? IconSizes.sm + 2;
    // Lepas color bawaan dari TextTheme agar warna teks mengikuti foregroundColor varian tombol.
    final baseTextStyle = defaultTextStyle == null
        ? const TextStyle()
        : TextStyle(
            fontFamily: defaultTextStyle.fontFamily,
            fontFamilyFallback: defaultTextStyle.fontFamilyFallback,
            fontSize: defaultTextStyle.fontSize,
            fontWeight: defaultTextStyle.fontWeight,
            fontStyle: defaultTextStyle.fontStyle,
            letterSpacing: defaultTextStyle.letterSpacing,
            wordSpacing: defaultTextStyle.wordSpacing,
            height: defaultTextStyle.height,
          );
    final resolvedTextStyle = baseTextStyle.merge(style?.textStyle).merge(textStyle);

    final content = IconTheme.merge(
      data: IconThemeData(size: effectiveIconSize),
      child: Row(
        mainAxisSize: isFullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isLoading) ...[
            SizedBox(
              width: effectiveIconSize,
              height: effectiveIconSize,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(_getLoadingColor(context)),
              ),
            ),
            SizedBox(width: iconSpacing),
          ] else if (icon != null) ...[
            icon!,
            SizedBox(width: iconSpacing),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: resolvedTextStyle,
            ),
          ),
          if (!isLoading && trailingIcon != null) ...[SizedBox(width: iconSpacing), trailingIcon!],
        ],
      ),
    );

    final effectiveStyle = _buildStyle(context, effectiveHeight).merge(buttonStyle);
    final callback = isLoading ? null : onPressed;

    final button = switch (variant) {
      AppButtonVariant.filled || AppButtonVariant.danger => FilledButton(
        onPressed: callback,
        style: effectiveStyle,
        child: content,
      ),
      AppButtonVariant.tonal => FilledButton.tonal(
        onPressed: callback,
        style: effectiveStyle,
        child: content,
      ),
      AppButtonVariant.outlined => OutlinedButton(
        onPressed: callback,
        style: effectiveStyle,
        child: content,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: callback,
        style: effectiveStyle,
        child: content,
      ),
      AppButtonVariant.elevated => ElevatedButton(
        onPressed: callback,
        style: effectiveStyle,
        child: content,
      ),
    };

    return Semantics(
      button: true,
      enabled: onPressed != null && !isLoading,
      label: label,
      child: isFullWidth ? SizedBox(width: double.infinity, child: button) : button,
    );
  }

  ButtonStyle _buildStyle(BuildContext context, double height) {
    final custom = style;
    final radius = custom?.borderRadius ?? Radii.button;
    final minSize = custom?.minimumSize ?? Size(isFullWidth ? double.infinity : 64, height);

    // FilledButton.tonal ikut memakai filledButtonTheme (oranye); tonal EIS = tombol sekunder netral.
    final defaultBg = switch (variant) {
      AppButtonVariant.danger => context.colors.error,
      AppButtonVariant.tonal => context.colors.secondaryContainer,
      _ => null,
    };
    final defaultFg = switch (variant) {
      AppButtonVariant.danger => context.colors.onError,
      AppButtonVariant.tonal => context.colors.onSecondaryContainer,
      _ => null,
    };

    final effectiveBg = custom?.backgroundColor ?? defaultBg;
    final effectiveFg = custom?.foregroundColor ?? defaultFg;
    final effectiveSide = custom?.borderColor != null || custom?.borderWidth != null
        ? BorderSide(
            color: custom?.borderColor ?? context.colors.outline,
            width: custom?.borderWidth ?? 1,
          )
        : variant == AppButtonVariant.tonal
        ? BorderSide(color: context.colors.outlineVariant)
        : null;

    return ButtonStyle(
      minimumSize: WidgetStatePropertyAll(minSize),
      padding: custom?.padding != null ? WidgetStatePropertyAll(custom!.padding) : null,
      elevation: custom?.elevation != null ? WidgetStatePropertyAll(custom!.elevation) : null,
      backgroundColor: effectiveBg != null ? WidgetStatePropertyAll(effectiveBg) : null,
      foregroundColor: effectiveFg != null ? WidgetStatePropertyAll(effectiveFg) : null,
      side: effectiveSide != null ? WidgetStatePropertyAll(effectiveSide) : null,
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
      ),
    );
  }

  Color _getLoadingColor(BuildContext context) {
    if (style?.foregroundColor != null) return style!.foregroundColor!;
    return switch (variant) {
      AppButtonVariant.filled => context.colors.onPrimary,
      AppButtonVariant.danger => context.colors.onError,
      AppButtonVariant.tonal => context.colors.onSecondaryContainer,
      AppButtonVariant.outlined ||
      AppButtonVariant.text ||
      AppButtonVariant.elevated => context.colors.primary,
    };
  }
}
