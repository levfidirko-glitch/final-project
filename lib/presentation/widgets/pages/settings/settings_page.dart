import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/localization/app_localizations.dart';
import '../../../../logic/settings/settings_bloc.dart';
import '../../../../logic/settings/settings_event.dart';
import '../../../../logic/settings/settings_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SwitchListTile(
                title: Text(t.t('dark_theme')),
                value: state.isDark,
                onChanged: (_) => context
                    .read<SettingsBloc>()
                    .add(SettingsToggleThemeEvent()),
              ),
              const SizedBox(height: 8),
              Text(t.t('language')),
              const SizedBox(height: 8),
              Row(
                children: [
                  ChoiceChip(
                    label: const Text('EN'),
                    selected: state.locale.languageCode == 'en',
                    onSelected: (_) => context
                        .read<SettingsBloc>()
                        .add(SettingsChangeLocaleEvent('en')),
                  ),
                  const SizedBox(width: 12),
                  ChoiceChip(
                    label: const Text('RU'),
                    selected: state.locale.languageCode == 'ru',
                    onSelected: (_) => context
                        .read<SettingsBloc>()
                        .add(SettingsChangeLocaleEvent('ru')),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
