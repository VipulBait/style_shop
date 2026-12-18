import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';

class CommonButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double height;
  final double borderRadius;
  final Color color;
  final Color textColor;
  final FontWeight fontWeight;
  final double fontSize;
  final bool isOutlined;
  final Color outlinedColor;
  final String? leftImage;
  final IconData? leftIcon;
  final Color? leftIconColor;
  final bool isFlexible;

  const CommonButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.height = 48,
    this.borderRadius = 12,
    this.color = AppColor.primary,
    this.textColor = AppColor.textColorWhite,
    this.fontWeight = FontWeight.w600,
    this.fontSize = 15,
    this.isOutlined = false,
    this.outlinedColor = AppColor.primary,
    this.leftImage,
    this.leftIcon,
    this.leftIconColor,
    this.isFlexible = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: isFlexible ? null : double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading
            ? null
            : () {
                FocusScope.of(context).unfocus();
                onPressed?.call();
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutlined ? Colors.transparent : color,
          foregroundColor: textColor,
          shadowColor: Colors.transparent,
          overlayColor: Colors.transparent,
          elevation: 0,
          side: isOutlined ? BorderSide(color: outlinedColor) : BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.3,
                  color: textColor,
                ),
              )
            : _buttonContent(),
      ),
    );
  }

  Widget _buttonContent() {
    if (leftImage == null && leftIcon == null) {
      return FittedBox(
        fit: BoxFit.scaleDown,
        child: CommonText(
          title: text,
          maxLines: 1,
          align: TextAlign.center,
          style: AppTextStyles.semiBoldHeading(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor,
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (leftImage != null) ...[
          Image.asset(leftImage!, height: 22),
          const SizedBox(width: 8),
        ],
        if (leftIcon != null) ...[
          Icon(leftIcon, color: leftIconColor, size: 18),
          const SizedBox(width: 6),
        ],
        Flexible(
          child: CommonText(
            title: text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            align: TextAlign.center,
            style: AppTextStyles.semiBoldHeading(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }
}
