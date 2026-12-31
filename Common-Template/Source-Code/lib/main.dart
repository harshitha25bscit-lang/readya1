import 'package:material_ui/material_ui.dart';

import 'screens/splash_screen.dart';
import 'services/local_database_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalDatabaseService.instance.init();
  runApp(const ReadyaApp());
}

class ReadyaApp extends StatelessWidget {
  const ReadyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'READYA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
