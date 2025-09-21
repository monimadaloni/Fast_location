import 'package:hive/hive.dart';

class AppStorage {
  static const String boxName = 'fastLocationBox';

  static Future<void> init() async {
    await Hive.openBox(boxName);
  }

  static Box get box => Hive.box(boxName);
}
