import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:music_player/firebase_options.dart';
import 'package:music_player/maincore/config/theme/app_theme.dart';
import 'package:music_player/mainfile/firstLogin/algorithm/theme_choose.dart';
import 'package:music_player/mainfile/splash/pages/splashscreen.dart';
import 'package:path_provider/path_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorage.webStorageDirectory
        : await getApplicationDocumentsDirectory(),
  );
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [BlocProvider(create: (_) => ThemeLogic())],
        child: BlocBuilder<ThemeLogic, ThemeMode>(
          builder: (context, mode) => MaterialApp(
              theme: AppTheme.LightTheme,   
              darkTheme: AppTheme.DarkTheme,
              themeMode: mode,
              debugShowCheckedModeBanner: false,
              home: const Splashscreen()),
        ));
  }
}
