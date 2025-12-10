import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/localization/app_localizations_delegate.dart';
import 'core/constants/theme/app_theme.dart';
import 'logic/auth/auth_bloc.dart';
import 'logic/auth/auth_state.dart';
import 'logic/settings/settings_bloc.dart';
import 'logic/settings/settings_state.dart';
import 'presentation/widgets/pages/auth/login_page.dart';
import 'presentation/widgets/pages/home/home_page.dart';

class CampusHubApp extends StatelessWidget {
  const CampusHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settingsState) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Campus Hub',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode:
              settingsState.isDark ? ThemeMode.dark : ThemeMode.light,
          locale: settingsState.locale,
          supportedLocales: const [
            Locale('en'),
            Locale('ru'),
          ],
          localizationsDelegates: AppLocalizationsDelegate.delegates,
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is Authenticated) {
                return const HomePage();
              } else if (state is Unauthenticated) {
                return const LoginPage();
              } else {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }
            },
          ),
        );
      },
    );
  }
}
