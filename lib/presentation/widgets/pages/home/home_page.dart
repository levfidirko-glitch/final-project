import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/localization/app_localizations.dart';
import '../../../../data/models/repositories/news_repository.dart';
import '../../../../logic/auth/auth_bloc.dart';
import '../../../../logic/auth/auth_event.dart';
import '../../../../logic/settings/settings_bloc.dart';
import '../../../../logic/settings/settings_event.dart';
import '../../../../logic/news/news_bloc.dart'; 
import '../animation/animation_page.dart';
import '../map/map_page.dart';
import '../news/news_page.dart';
import '../qr/qr_page.dart';
import '../settings/settings_page.dart';
import 'widgets/bottom_nav.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    final pages = [
      BlocProvider(
        create: (_) =>
            NewsBloc(RepositoryProvider.of<NewsRepository>(context)),
        child: const NewsPage(),
      ),
      const AnimationPage(),
      const MapPage(),
      const QrPage(),
      const SettingsPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Campus Hub'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<SettingsBloc>().add(
                    SettingsToggleThemeEvent(),
                  );
            },
            icon: const Icon(Icons.brightness_6),
          ),
          IconButton(
            onPressed: () {
              context.read<AuthBloc>().add(SignOutRequested());
            },
            icon: const Icon(Icons.logout),
            tooltip: t.t('logout'),
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: HomeBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
