import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'data/models/journal_entry.dart';
import 'data/repositories/ambience_repository.dart';
import 'data/repositories/journal_repository.dart';
import 'data/repositories/session_repository.dart';
import 'providers/ambience_provider.dart';
import 'providers/journal_provider.dart';
import 'providers/session_provider.dart';
import 'providers/theme_provider.dart';
import 'shared/theme/app_theme.dart';
import 'features/ambience/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init Hive
  await Hive.initFlutter();
  Hive.registerAdapter(JournalEntryAdapter());

  runApp(const ArvyaXApp());
}

class ArvyaXApp extends StatelessWidget {
  const ArvyaXApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ambienceRepo = AmbienceRepository();
    final journalRepo = JournalRepository();
    final sessionRepo = SessionRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()..init()),
        ChangeNotifierProvider(
          create: (_) => AmbienceProvider(ambienceRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => SessionProvider(sessionRepo)..restoreSession(),
        ),
        ChangeNotifierProvider(
          create: (_) => JournalProvider(journalRepo)..init(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (_, themeProvider, __) {
          return MaterialApp(
            title: 'ArvyaX',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
