import 'package:antinote_app/ui/utils/utils.dart';
import 'package:material_ui/material_ui.dart';

class FieldWidget extends StatefulWidget {
  final TextEditingController controller;

  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final int? maxLines;
  final int? minLines;

  final bool? autoCorrect;
  final Iterable<String>? autofillHints;

  final String? hintText;
  final TextInputType? keyboardType;
  final TextInputAction? inputAction;
  final bool obscureText;
  final bool autofocus;

  final Widget? leading;
  final Widget? trailing;

  const FieldWidget({
    super.key,
    required this.controller,

    this.onChanged,
    this.onSubmitted,
    this.maxLines = 1,
    this.minLines,

    this.autoCorrect,
    this.autofillHints,
    this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.inputAction,
    this.autofocus = false,

    this.leading,
    this.trailing,
  });

  @override
  State<FieldWidget> createState() => _FieldWidgetState();
}

class _FieldWidgetState extends State<FieldWidget> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;
    final iconColor = isFocused ? context.c.primary : context.c.outline;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: isFocused
            ? context.c.surfaceContainerHighest
            : context.c.surfaceContainer,
        borderRadius: const .all(.circular(17)),
        border: .all(
          color: isFocused ? context.c.primary : Colors.transparent,
          width: 1.5,
        ),
      ),

      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,

        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        maxLines: widget.maxLines,
        minLines: widget.minLines,

        autocorrect: widget.autoCorrect,
        autofillHints: widget.autofillHints,
        keyboardType: widget.keyboardType,
        textInputAction: widget.inputAction,
        obscureText: widget.obscureText,
        autofocus: widget.autofocus,

        textAlignVertical: .center,
        style: const TextStyle(fontWeight: .w600),

        decoration: InputDecoration(
          contentPadding: EdgeInsetsDirectional.only(
            start: widget.leading == null ? 16 : 0,
            end: widget.trailing == null ? 16 : 0,
            top: 12,
            bottom: 12,
          ),

          border: .none,
          enabledBorder: .none,
          focusedBorder: .none,

          hintStyle: TextStyle(color: context.c.outline, fontWeight: .w500),
          hintText: widget.hintText,
          hintMaxLines: 1,

          prefixIcon: widget.leading,
          prefixIconColor: iconColor,
          prefixIconConstraints: const BoxConstraints(minWidth: 44),

          suffixIcon: widget.trailing,
          suffixIconColor: iconColor,
          suffixIconConstraints: const BoxConstraints(minWidth: 44),
        ),
      ),
    );
  }
}
