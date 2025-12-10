import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart'; 

import 'app.dart';
import 'data/models/repositories/auth_repository.dart';
import 'data/models/repositories/news_repository.dart';
import 'logic/auth/auth_bloc.dart';
import 'logic/auth/auth_event.dart';
import 'logic/settings/settings_bloc.dart';
import 'logic/settings/settings_event.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final authRepository = AuthRepository();
  final newsRepository = NewsRepository();

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: newsRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) =>
                AuthBloc(authRepository)..add(AuthCheckRequested()),
          ),
          BlocProvider(
            create: (_) =>
                SettingsBloc()..add(SettingsLoadEvent()),
          ),
        ],
        child: const CampusHubApp(),
      ),
    ),
  );
}
