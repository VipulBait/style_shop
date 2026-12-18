import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:shopping_app/res/colors/app_color.dart';

class CommonTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool isPassword;
  final bool obscure;
  final VoidCallback? onTogglePassword;
  final TextInputType keyboardType;
  final Widget? rightIcon;
  final VoidCallback? onRightIconTap;
  final double borderRadius;
  final double padding;
  final Color fillColor;
  final Color borderColor;
  final Color? textColor;
  final Color hintColor;
  final int? maxLength;
  final bool readOnly;
  final FocusNode? focusNode;
  final int? maxLines;
  final Widget? prefixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final TextCapitalization textCapitalization;

  const CommonTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.isPassword = false,
    this.obscure = false,
    this.onTogglePassword,
    this.keyboardType = TextInputType.text,
    this.rightIcon,
    this.onRightIconTap,
    this.borderRadius = 10,
    this.fillColor = AppColor.textFieldBg,
    this.borderColor = AppColor.textFieldBorder,
    this.textColor,
    this.hintColor = AppColor.textColorLabel,
    this.maxLength,
    this.padding = 16,
    this.readOnly = false,
    this.focusNode,
    this.maxLines = 1,
    this.prefixIcon,
    this.onTap,
    this.onChanged,
    this.inputFormatters,
    this.validator,
    this.autovalidateMode,
    this.textCapitalization = TextCapitalization.none,
  });

  @override
  Widget build(BuildContext context) {
    final multiline = (maxLines ?? 1) > 1;
    return Material(
      type: MaterialType.transparency,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: onTap,
        child: AbsorbPointer(
          absorbing: onTap != null,
          child: TextFormField(
            key: !multiline && isPassword ? ValueKey<bool>(obscure) : null,
            focusNode: focusNode,
            controller: controller,
            readOnly: readOnly,
            maxLines: maxLines,
            maxLength: maxLength,
            onChanged: onChanged,
            validator: validator,
            autovalidateMode: autovalidateMode,
            textCapitalization: textCapitalization,
            onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
            obscureText: !multiline && isPassword && obscure,
            keyboardType: multiline ? TextInputType.multiline : keyboardType,
            textInputAction: multiline
                ? TextInputAction.newline
                : TextInputAction.done,
            inputFormatters: [
              FilteringTextInputFormatter.deny(RegExp(r'[<>]')),
              if (keyboardType == TextInputType.number)
                FilteringTextInputFormatter.digitsOnly,
              if (keyboardType == TextInputType.number && maxLength != null)
                LengthLimitingTextInputFormatter(maxLength),
              ...?inputFormatters,
            ],
            style: TextStyle(
              color: textColor ?? AppColor.textColorBlack,
              fontSize: 14,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: fillColor,
              hintText: hint,
              counter: const Offstage(),
              hintStyle: TextStyle(color: hintColor, fontSize: 13),
              prefixIcon: prefixIcon == null
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(left: 12, right: 8),
                      child: prefixIcon,
                    ),
              prefixIconConstraints: prefixIcon == null
                  ? null
                  : const BoxConstraints(minWidth: 44, minHeight: 44),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(color: borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(color: borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(color: borderColor),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(color: borderColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius),
                borderSide: BorderSide(color: borderColor),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: padding,
              ),
              suffixIcon: !multiline && isPassword
                  ? IconButton(
                      key: ValueKey<bool>(obscure),
                      onPressed: onTogglePassword,
                      icon: Icon(
                        obscure ? Icons.visibility_off : Icons.visibility,
                        color: AppColor.textColorLabel,
                      ),
                    )
                  : rightIcon == null
                  ? null
                  : IconButton(onPressed: onRightIconTap, icon: rightIcon!),
            ),
          ),
        ),
      ),
    );
  }
}
