import 'package:material_ui/material_ui.dart';

class CommonText extends StatelessWidget {
  final String title;
  final double padding;
  final TextOverflow overflow;
  final TextAlign align;
  final int? maxLines;
  final TextStyle style;

  const CommonText({
    super.key,
    required this.title,
    required this.style,
    this.padding = 0,
    this.overflow = TextOverflow.visible,
    this.align = TextAlign.left,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    final safeTitle = title.trim();
    if (safeTitle.isEmpty) return const SizedBox.shrink();

    final spans = _parseBoldText(safeTitle, style);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding),
      child: RichText(
        textAlign: align,
        maxLines: maxLines,
        overflow: overflow,
        text: TextSpan(children: spans),
      ),
    );
  }

  List<TextSpan> _parseBoldText(String text, TextStyle baseStyle) {
    final spans = <TextSpan>[];
    final expression = RegExp(r'<b>(.*?)</b>');
    var start = 0;

    for (final match in expression.allMatches(text)) {
      if (match.start > start) {
        spans.add(
          TextSpan(text: text.substring(start, match.start), style: baseStyle),
        );
      }
      spans.add(
        TextSpan(
          text: match.group(1) ?? '',
          style: baseStyle.copyWith(
            fontWeight: FontWeight.bold,
            fontSize: (baseStyle.fontSize ?? 14) + 4,
          ),
        ),
      );
      start = match.end;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start), style: baseStyle));
    }
    return spans.isEmpty ? [TextSpan(text: text, style: baseStyle)] : spans;
  }
}
