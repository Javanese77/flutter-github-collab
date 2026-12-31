import 'package:material_ui/material_ui.dart';

class SleepWellLogo extends StatelessWidget {
  final double fontSize;

  const SleepWellLogo({super.key, this.fontSize = 20});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.nights_stay_rounded,
            color: colorScheme.primary,
            size: fontSize,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'SleepWell',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }
}
