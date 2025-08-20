import 'package:flutter/widgets.dart';

class StyledText extends StatelessWidget {
  const StyledText({
    required this.text,
    required this.size,
    required this.color,
    this.backgroundColor,
    super.key,
  });
  final String text;
  final double size;
  final Color color;
  final Color? backgroundColor;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        color: color,
        backgroundColor: backgroundColor,
      ),
    );
    // If backgroundColor is null, TextStyle will not apply it.
  }
}
