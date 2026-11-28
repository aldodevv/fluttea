import 'package:fluttea/core/constants/ui/durations.dart';
import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:fluttea/core/utils/debounce.dart';
import 'package:fluttea/core/widgets/inputs/app_input_style.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

export 'package:fluttea/core/widgets/inputs/app_input_style.dart';

class AppTextField extends StatefulWidget {
  const new({
    super.key,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.type = AppInputType.text,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onSearch,
    this.onSubmitted,
    this.onTap,
    this.validator,
    this.enabled = true,
    this.readOnly = false,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.autofocus = false,
    this.debounceDelay = AppDurations.debounce,
    this.style,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final AppInputType type;
  final String? label;
  final String? hint;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSearch;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool autofocus;
  final Duration debounceDelay;
  final AppInputStyle? style;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  TextEditingController? _internalController;
  Debouncer? _debouncer;
  late bool _obscureText = _isPassword;

  bool get _isPassword => widget.isPassword || widget.type == AppInputType.password;
  bool get _isSearch => widget.type == AppInputType.search;

  TextEditingController get _effectiveController =>
      widget.controller ??
      (_internalController ??= TextEditingController(text: widget.initialValue));

  @override
  void initState() {
    super.initState();
    if (_isSearch && widget.onSearch != null) {
      _debouncer = Debouncer(delay: widget.debounceDelay);
    }
    if (_isSearch) {
      _effectiveController.addListener(_handleControllerUpdate);
    }
  }

  @override
  void didUpdateWidget(covariant AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller && _isSearch) {
      oldWidget.controller?.removeListener(_handleControllerUpdate);
      _effectiveController.addListener(_handleControllerUpdate);
    }
    if (oldWidget.isPassword != widget.isPassword || oldWidget.type != widget.type) {
      _obscureText = _isPassword;
    }
  }

  @override
  void dispose() {
    if (_isSearch) {
      _effectiveController.removeListener(_handleControllerUpdate);
    }
    _internalController?.dispose();
    _debouncer?.dispose();
    super.dispose();
  }

  void _handleControllerUpdate() {
    if (mounted) setState(() {});
  }

  void _handleChanged(String value) {
    widget.onChanged?.call(value);
    if (_isSearch && widget.onSearch != null) {
      _debouncer ??= Debouncer(delay: widget.debounceDelay);
      _debouncer!.run(() => widget.onSearch?.call(value));
    }
  }

  void _clearSearch() {
    _effectiveController.clear();
    _handleChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final useController = widget.controller != null || _isSearch;
    final effectivePrefix = widget.prefixIcon ?? _defaultPrefixIcon();
    final effectiveSuffix = _resolveSuffixIcon(context);
    final effectiveMaxLines = _isPassword
        ? 1
        : widget.maxLines ?? (widget.type == AppInputType.multiline ? 4 : 1);
    final effectiveMinLines = widget.minLines ?? (widget.type == AppInputType.multiline ? 3 : null);

    return TextFormField(
      controller: useController ? _effectiveController : null,
      initialValue: useController ? null : widget.initialValue,
      focusNode: widget.focusNode,
      obscureText: _isPassword && _obscureText,
      keyboardType: widget.keyboardType ?? _defaultKeyboardType(),
      textInputAction: widget.textInputAction ?? _defaultInputAction(),
      inputFormatters: widget.inputFormatters ?? _defaultFormatters(),
      onChanged: _handleChanged,
      onFieldSubmitted: widget.onSubmitted,
      onTap: widget.onTap,
      validator: widget.validator,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      maxLines: effectiveMaxLines,
      minLines: effectiveMinLines,
      maxLength: widget.maxLength,
      autofocus: widget.autofocus,
      style: style?.textStyle ?? context.text.bodyMedium,
      decoration: _buildDecoration(
        context,
        prefixIcon: effectivePrefix,
        suffixIcon: effectiveSuffix,
      ),
    );
  }

  Widget? _defaultPrefixIcon() {
    return switch (widget.type) {
      AppInputType.search => const Icon(Icons.search_rounded),
      AppInputType.email => const Icon(Icons.email_outlined),
      AppInputType.phone => const Icon(Icons.phone_outlined),
      AppInputType.url => const Icon(Icons.link_rounded),
      _ => null,
    };
  }

  Widget? _resolveSuffixIcon(BuildContext context) {
    if (_isPassword) {
      return IconButton(
        icon: Icon(
          _obscureText ? Icons.visibility : Icons.visibility_off,
          color: widget.style?.suffixIconColor ?? context.colors.onSurfaceVariant,
        ),
        onPressed: () => setState(() => _obscureText = !_obscureText),
      );
    }

    if (_isSearch && widget.suffixIcon == null) {
      if (_effectiveController.text.isEmpty) return null;
      return IconButton(
        icon: Icon(
          Icons.clear_rounded,
          color: widget.style?.suffixIconColor ?? context.colors.onSurfaceVariant,
        ),
        onPressed: _clearSearch,
      );
    }

    return widget.suffixIcon;
  }

  TextInputType _defaultKeyboardType() {
    return switch (widget.type) {
      AppInputType.text => TextInputType.text,
      AppInputType.search => TextInputType.text,
      AppInputType.password => TextInputType.visiblePassword,
      AppInputType.email => TextInputType.emailAddress,
      AppInputType.number => TextInputType.number,
      AppInputType.phone => TextInputType.phone,
      AppInputType.multiline => TextInputType.multiline,
      AppInputType.url => TextInputType.url,
    };
  }

  TextInputAction _defaultInputAction() {
    return switch (widget.type) {
      AppInputType.search => TextInputAction.search,
      AppInputType.multiline => TextInputAction.newline,
      _ => TextInputAction.next,
    };
  }

  List<TextInputFormatter>? _defaultFormatters() {
    return switch (widget.type) {
      AppInputType.number => [FilteringTextInputFormatter.digitsOnly],
      _ => null,
    };
  }

  InputDecoration _buildDecoration(
    BuildContext context, {
    required Widget? prefixIcon,
    required Widget? suffixIcon,
  }) {
    final style = widget.style;
    final hasCustomBorder =
        style?.borderRadius != null ||
        style?.borderColor != null ||
        style?.focusedBorderColor != null ||
        style?.errorBorderColor != null ||
        style?.borderWidth != null;

    final radius = BorderRadius.circular(style?.borderRadius ?? Radii.md);
    final borderWidth = style?.borderWidth ?? 1;

    OutlineInputBorder? makeBorder(Color color, {double? width}) => hasCustomBorder
        ? OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: color, width: width ?? borderWidth),
          )
        : null;

    return InputDecoration(
      labelText: widget.label,
      hintText: widget.hint ?? (_isSearch ? context.l10n.searchHint : null),
      helperText: widget.helperText,
      errorText: widget.errorText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      prefixIconColor: style?.prefixIconColor,
      suffixIconColor: style?.suffixIconColor,
      filled: style?.filled,
      fillColor: style?.fillColor,
      contentPadding: style?.contentPadding,
      labelStyle: style?.labelStyle,
      hintStyle: style?.hintStyle,
      errorStyle: style?.errorStyle,
      helperStyle: style?.helperStyle,
      border: makeBorder(style?.borderColor ?? context.colors.outline),
      enabledBorder: makeBorder(style?.borderColor ?? context.colors.outline),
      focusedBorder: makeBorder(
        style?.focusedBorderColor ?? context.colors.primary,
        width: style?.borderWidth ?? 2,
      ),
      errorBorder: makeBorder(style?.errorBorderColor ?? context.colors.error),
      focusedErrorBorder: makeBorder(
        style?.errorBorderColor ?? context.colors.error,
        width: style?.borderWidth ?? 2,
      ),
    );
  }
}
