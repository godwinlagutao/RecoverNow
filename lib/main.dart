import 'package:material_ui/material_ui.dart';
import 'screens/app_shell.dart';
import 'services/theme_storage.dart';
import 'theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    ThemeStorage().load().then((m) {
      if (m == null || !mounted) return;
      setState(() {
        _mode = m == 'dark'
            ? ThemeMode.dark
            : m == 'light'
                ? ThemeMode.light
                : ThemeMode.system;
      });
    });
  }

  Future<void> _setMode(ThemeMode mode) async {
    setState(() => _mode = mode);
    await ThemeStorage().save(
      mode == ThemeMode.dark
          ? 'dark'
          : mode == ThemeMode.light
              ? 'light'
              : 'system',
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recovery App',
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _mode,
      home: AppShell(onThemeModeChanged: _setMode, themeMode: _mode),
    );
  }
}