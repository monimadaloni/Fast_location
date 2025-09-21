import 'package:fast_location/src/app_widget.dart';
import 'package:fast_location/src/modules/home/model/address_model.dart';
import 'package:fast_location/src/shared/storage/app_storage.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(AddressModelAdapter());
  await AppStorage.init();

  runApp(const AppWidget());
}
