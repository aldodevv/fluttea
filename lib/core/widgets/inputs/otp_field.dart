import 'package:fluttea/core/constants/ui/radii.dart';
import 'package:fluttea/core/constants/ui/spacing.dart';
import 'package:fluttea/core/extensions/context_x.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Input kode OTP per digit. Lebar kotak menyesuaikan ruang (aman di layar 360dp),
/// hapus di kotak kosong mundur ke kotak sebelumnya, tempel kode utuh mengisi semua kotak.
class OtpField extends StatefulWidget {
  const new({
    super.key,
    required this.onCompleted,
    this.length = 6,
    this.onChanged,
    this.autofocus = false,
    this.enabled = true,
    this.hasError = false,
  });

  final int length;
  final ValueChanged<String> onCompleted;
  final ValueChanged<String>? onChanged;
  final bool autofocus;
  final bool enabled;

  /// Garis tepi merah pada semua kotak (mis. kode salah).
  final bool hasError;

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  late final List<TextEditingController> _controllers;
  late final List<FocusNode> _focusNodes;

  static const double _boxHeight = 52;
  static const double _maxBoxWidth = 48;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.length, (_) => TextEditingController());
    _focusNodes = List.generate(widget.length, (index) {
      return FocusNode(onKeyEvent: (node, event) => _onKey(index, event));
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  KeyEventResult _onKey(int index, KeyEvent event) {
    final isBackspace = event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace;
    if (isBackspace && _controllers[index].text.isEmpty && index > 0) {
      _controllers[index - 1].clear();
      _focusNodes[index - 1].requestFocus();
      _notify();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _onDigitChanged(int index, String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length > 1) {
      _fillFrom(index, digits);
      return;
    }

    if (digits.isNotEmpty) {
      if (index + 1 < widget.length) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
      }
    } else if (index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    _notify();
  }

  // Tempel / autofill mengirim beberapa digit sekaligus ke satu kotak.
  void _fillFrom(int start, String digits) {
    var cursor = start;
    for (final digit in digits.split('')) {
      if (cursor >= widget.length) break;
      _controllers[cursor].text = digit;
      cursor++;
    }
    if (cursor >= widget.length) {
      _focusNodes.last.unfocus();
    } else {
      _focusNodes[cursor].requestFocus();
    }
    _notify();
  }

  void _notify() {
    final code = _controllers.map((c) => c.text).join();
    widget.onChanged?.call(code);
    if (code.length == widget.length) {
      widget.onCompleted(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final errorBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(Radii.md),
      borderSide: BorderSide(color: context.colors.error),
    );

    return Row(
      spacing: Spacing.xs + 2,
      children: List.generate(widget.length, (index) {
        return Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxBoxWidth),
              child: SizedBox(
                height: _boxHeight,
                child: TextField(
                  controller: _controllers[index],
                  focusNode: _focusNodes[index],
                  autofocus: widget.autofocus && index == 0,
                  enabled: widget.enabled,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  textAlignVertical: TextAlignVertical.center,
                  autofillHints: index == 0 ? const [AutofillHints.oneTimeCode] : null,
                  style: context.text.titleLarge,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    counterText: '',
                    contentPadding: EdgeInsets.zero,
                    enabledBorder: widget.hasError ? errorBorder : null,
                    focusedBorder: widget.hasError ? errorBorder : null,
                  ),
                  onChanged: (val) => _onDigitChanged(index, val),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
