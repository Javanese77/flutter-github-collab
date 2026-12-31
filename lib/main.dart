import 'package:material_ui/material_ui.dart';

import 'core/app_theme.dart';
import 'features/home/home_page.dart';

void main() {
  runApp(const SleepWellApp());
}

class SleepWellApp extends StatelessWidget {
  const SleepWellApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SleepWell',
      debugShowCheckedModeBanner: false,
      theme: SleepWellTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
