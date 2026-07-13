import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'models/memory.dart';
import 'services/supabase_service.dart';
import 'providers/auth_provider.dart';
import 'providers/memories_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/locale_provider.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/memory_detail_screen.dart';
import 'screens/main_shell.dart';
import 'widgets/route_transitions.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  await SupabaseService.instance.initialize();
  runApp(const LifeReplayApp());
}

class LifeReplayApp extends StatelessWidget {
  const LifeReplayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MemoriesProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
      ],
      child: Consumer2<ThemeProvider, LocaleProvider>(
        builder: (context, theme, locale, _) {
          return MaterialApp(
        title: 'Life Replay',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: theme.mode,
        locale: locale.locale,
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: const SplashScreen(),
        onGenerateRoute: (settings) {
          if (settings.name == '/memory-detail' && settings.arguments is Memory) {
            return SlideRoute(page: MemoryDetailScreen(memory: settings.arguments as Memory));
          }
          final routes = <String, WidgetBuilder>{
            '/auth': (context) => const AuthScreen(),
            '/onboarding': (context) => const OnboardingScreen(),
            '/home': (context) => const MainShell(),
          };
          final builder = routes[settings.name];
          if (builder != null) return MaterialPageRoute(builder: builder, settings: settings);
          return MaterialPageRoute(builder: (_) => const MainShell(), settings: settings);
        },
      );
    },
      ),
    );
  }
}
