import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/app.dart';
import 'app/app_state.dart';
import 'data/local/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  final appState = AppState(storage);
  await appState.init();
  runApp(
    ChangeNotifierProvider.value(
      value: appState,
      child: const CobolRetroAcademyApp(),
    ),
  );
}
