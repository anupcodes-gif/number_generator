import 'package:material_ui/material_ui.dart';

class NumberBox extends StatelessWidget {
  const NumberBox({
    super.key,
    required this.value,
    required this.width,
    required this.height,
    required this.fontSize,
    this.highlight,
  });

  final String value;
  final double width;
  final double height;
  final double fontSize;
  final bool? highlight;

  @override
  Widget build(BuildContext context) {
    final Color borderColor = highlight == null
        ? Theme.of(context).colorScheme.outline
        : (highlight! ? Colors.green.shade600 : Colors.red.shade600);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: borderColor, width: 3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        value,
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w600),
      ),
    );
  }
}
