
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';

// مزود قاعدة البيانات
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();

  // إغلاق قاعدة البيانات عند التخلص من المزود
  ref.onDispose(database.close);

  return database;
});
