import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'providers/collab_provider.dart';
import 'design/app_theme.dart';
import 'design/components/workspace_shell.dart';
import 'screens/dashboard_screen.dart';
import 'screens/teams_screen.dart';
import 'screens/deadlines_screen.dart';
import 'screens/history_screen.dart';

void main() => runApp(ChangeNotifierProvider(
  create: (_) => CollabProvider(), child: const TeamCollabApp()));

class TeamCollabApp extends StatefulWidget {
  const TeamCollabApp({super.key});
  @override
  State<TeamCollabApp> createState() => _TeamCollabAppState();
}

class _TeamCollabAppState extends State<TeamCollabApp> {
  ThemeMode mode = ThemeMode.system;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false, title: 'TeamCollab',
    theme: AppTheme.light(), darkTheme: AppTheme.dark(), themeMode: mode,
    themeAnimationDuration: const Duration(milliseconds: 250),
    locale: const Locale('fr'),
    supportedLocales: const [Locale('fr')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: HomeScreen(mode: mode, onTheme: (value) => setState(() => mode = value)),
  );
}

class HomeScreen extends StatefulWidget {
  final ThemeMode mode;
  final ValueChanged<ThemeMode> onTheme;
  const HomeScreen({super.key, required this.mode, required this.onTheme});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;
  @override
  Widget build(BuildContext context) => WorkspaceShell(
    selected: selected, onSelected: (value) => setState(() => selected = value),
    mode: widget.mode, onTheme: widget.onTheme,
    child: IndexedStack(index: selected, children: [
      DashboardScreen(onTeams: () => setState(() => selected = 1),
        onHistory: () => setState(() => selected = 3)),
      const TeamsScreen(), const DeadlinesScreen(), const HistoryScreen(),
    ]),
  );
}
