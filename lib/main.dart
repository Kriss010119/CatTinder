import 'package:cat_tinder/config/env.dart';
import 'package:cat_tinder/screens/home/home_screen.dart';
import 'package:cat_tinder/screens/splash/splash_screen.dart';
import 'package:cat_tinder/services/cat_repository.dart';
import 'package:cat_tinder/state/cat_controller.dart';
import 'package:cat_tinder/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (Env.catApiKey.isEmpty) {
    runApp(const _ConfigErrorApp());
    return;
  }

  runApp(MyApp(repository: CatRepository(apiKey: Env.catApiKey)));
}

class MyApp extends StatefulWidget {
  final CatRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void dispose() {
    widget.repository.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<CatRepository>.value(value: widget.repository),
        ChangeNotifierProvider<CatController>(
          create: (context) =>
              CatController(repository: context.read<CatRepository>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CatTinder',
        theme: AppTheme.light,
        initialRoute: '/splash',
        routes: {
          '/splash': (_) => SplashScreen(),
          '/home': (_) => const HomeScreen(),
        },
      ),
    );
  }
}

class _ConfigErrorApp extends StatelessWidget {
  const _ConfigErrorApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'CAT_API_KEY не задан.\n\n'
              'Запустите:\nflutter run --dart-define-from-file=env.json',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
