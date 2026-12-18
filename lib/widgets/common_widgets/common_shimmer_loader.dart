import 'package:material_ui/material_ui.dart';

class CommonShimmerLoader extends StatefulWidget {
  final double height;
  final double? width;
  final double borderRadius;

  const CommonShimmerLoader({
    super.key,
    this.height = 100,
    this.width,
    this.borderRadius = 16,
  });

  @override
  State<CommonShimmerLoader> createState() => _CommonShimmerLoaderState();
}

class _CommonShimmerLoaderState extends State<CommonShimmerLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final shift = -1.5 + (_controller.value * 3);
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment(shift, 0),
              end: Alignment(shift + 1.4, 0),
              colors: const [
                Color(0xFFE9ECEB),
                Color(0xFFF7F8F7),
                Color(0xFFE9ECEB),
              ],
            ),
          ),
        );
      },
    );
  }
}
