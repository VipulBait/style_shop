import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/res/colors/app_color.dart';
import 'package:shopping_app/widgets/common_widgets/common_shimmer_loader.dart';

class CommonNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool showShimmerWhileLoading;
  final Color backgroundColor;

  const CommonNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
    this.showShimmerWhileLoading = true,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final imageWidth =
            width ??
            (constraints.maxWidth.isFinite ? constraints.maxWidth : null);
        final imageHeight =
            height ??
            (constraints.maxHeight.isFinite ? constraints.maxHeight : null);
        final uri = _safeImageUri(imageUrl);
        if (uri == null) {
          return _imageError(imageWidth, imageHeight);
        }

        return Image.network(
          uri.toString(),
          width: imageWidth,
          height: imageHeight,
          fit: fit,
          gaplessPlayback: true,
          headers: const {'Accept': 'image/*'},
          loadingBuilder: showShimmerWhileLoading
              ? (context, child, progress) {
                  if (progress == null) return child;
                  return CommonShimmerLoader(
                    height: imageHeight ?? 100,
                    width: imageWidth,
                    borderRadius: 8,
                  );
                }
              : null,
          errorBuilder: (context, error, stackTrace) =>
              _imageError(imageWidth, imageHeight),
        );
      },
    );
  }

  Widget _imageError(double? imageWidth, double? imageHeight) => Container(
    width: imageWidth,
    height: imageHeight,
    color: backgroundColor,
    alignment: Alignment.center,
    child: const Icon(
      Icons.image_not_supported_outlined,
      color: AppColor.textColorLabel,
    ),
  );

  Uri? _safeImageUri(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final uri = Uri.tryParse(value.trim());
    if (uri == null || uri.host.isEmpty) return null;
    if (uri.scheme != 'https' && uri.scheme != 'http') return null;
    return uri;
  }
}
