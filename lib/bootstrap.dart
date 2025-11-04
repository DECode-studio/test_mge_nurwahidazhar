import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/flavor/app_flavor.dart';
import 'data/repositories/photo_repository.dart';
import 'data/services/local_storage_service.dart';

Future<void> bootstrap(AppFlavor flavor) async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final localStorageService = LocalStorageService(sharedPreferences);
  final photoRepository = PhotoRepository();
  final imagePicker = ImagePicker();

  runApp(
    MultiProvider(
      providers: [
        Provider.value(value: localStorageService),
        Provider.value(value: photoRepository),
        Provider.value(value: imagePicker),
      ],
      child: MyApp(
        flavor: flavor,
      ),
    ),
  );
}
