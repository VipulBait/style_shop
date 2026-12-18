import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/res/common_style/common_text_style.dart';
import 'package:shopping_app/widgets/common_widgets/common_button.dart';
import 'package:shopping_app/widgets/common_widgets/common_text.dart';

class CommonEmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool showAction;
  final VoidCallback? onClick;
  final String actionText;

  const CommonEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.showAction = true,
    this.onClick,
    this.actionText = 'Try again',
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: AppColor.appBackgroundTwo,
            child: Icon(icon, size: 36, color: AppColor.primary),
          ),
          const SizedBox(height: 16),
          CommonText(
            title: title,
            style: AppTextStyles.semiBoldHeading(
              fontSize: 18,
              color: AppColor.textColorBlack,
            ),
            align: TextAlign.center,
          ),
          if (subtitle.trim().isNotEmpty) ...[
            const SizedBox(height: 8),
            CommonText(
              title: subtitle,
              style: AppTextStyles.regularHeading(fontSize: 14),
              align: TextAlign.center,
            ),
          ],
          if (showAction && onClick != null) ...[
            const SizedBox(height: 18),
            SizedBox(
              width: 170,
              child: CommonButton(
                text: actionText,
                onPressed: onClick,
                height: 46,
                borderRadius: 14,
                fontSize: 14,
                leftIcon: icon == Icons.search_off_rounded
                    ? Icons.close_rounded
                    : Icons.refresh_rounded,
                leftIconColor: AppColor.textColorWhite,
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
