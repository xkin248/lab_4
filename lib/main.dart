import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'aesthetic_screen.dart';
import 'auth_screen.dart';
import 'database.dart';
import 'models.dart';
import 'theme.dart';
import 'theme_prefs.dart';
import 'wardrobe_screen.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  db = await AppDatabase.open();
  final isDark = await ThemePrefs.loadThemeMode();
  runApp(StyleApp(initialDark: isDark));
}
class StyleApp extends StatefulWidget {
  const StyleApp({super.key, this.initialDark = true});
  final bool initialDark;
  @override
  State<StyleApp> createState() => _StyleAppState();
}
class _StyleAppState extends State<StyleApp> {
  late bool _isDarkMode = widget.initialDark;
  User? _user;

  Future<void> _toggleTheme() async {
    setState(() => _isDarkMode = !_isDarkMode);
    await ThemePrefs.saveThemeMode(_isDarkMode);
  }
  bool _changingStyle = false;
  void _onLogin(User u) => setState(() {
    _user = u;
    _changingStyle = false;
  });
  void _onAestheticSaved(String id) => setState(() {
    _user = User(_user!.id, _user!.email, id);
    _changingStyle = false;
  });
  void _logout() => setState(() => _user = null);
  @override
  Widget build(BuildContext context) {
    AppColors.isDark = _isDarkMode;
    final a = aestheticById(_user?.aesthetic);
    final accent = a == null ? AppColors.brand : Color(a.color);
    // Which screen to show: login -> picker -> wardrobe.
    Widget screen;
    if (_user == null) {
      screen = AuthScreen(onLogin: _onLogin);
    } else if (_user!.aesthetic == null || _changingStyle) {
      screen = AestheticPickerScreen(
        user: _user!,
        onSaved: _onAestheticSaved,
        onCancel: _user!.aesthetic == null
            ? null
            : () => setState(() => _changingStyle = false),
        onLogout: _logout,
      );
    } else {
      screen = WardrobeScreen(
        // New key when the style changes, so the wardrobe reloads.
        key: ValueKey('${_user!.id}-${_user!.aesthetic}'),
        user: _user!,
        onChangeStyle: () => setState(() => _changingStyle = true),
        onToggleTheme: _toggleTheme,
        onLogout: _logout,
      );
    }
    return MaterialApp(
      title: 'StyleTS',
      debugShowCheckedModeBanner: false,
      theme: appTheme(accent),
      // Light status-bar icons on the dark background (Android).
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: (_isDarkMode ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: AppColors.bg,
          systemNavigationBarIconBrightness: _isDarkMode ? Brightness.light : Brightness.dark,
        ),
        child: child!,
      ),
      // Screens fade and slide in when they change.
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: screen,
      ),
    );
  }
}
