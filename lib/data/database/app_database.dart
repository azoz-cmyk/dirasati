
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// جدول المواد الدراسية
class Subjects extends Table {
  // المعرف الفريد للمادة
  TextColumn get id => text()();

  // اسم المادة
  TextColumn get name => text().withLength(min: 1, max: 100)();

  // وصف اختياري للمادة
  TextColumn get description => text().nullable()();

  // تاريخ إنشاء المادة
  DateTimeColumn get createdAt => dateTime()();

  // تاريخ آخر تعديل
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// قاعدة البيانات الرئيسية
@DriftDatabase(tables: [Subjects])
class AppDatabase extends _$AppDatabase {
  // الاتصال الطبيعي بقاعدة بيانات التطبيق
  AppDatabase() : super(_openConnection());

  // اتصال مخصص للاختبارات
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;
}

// فتح قاعدة البيانات المحلية
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File(
      p.join(directory.path, 'study_organizer.sqlite'),
    );

    return NativeDatabase.createInBackground(file);
  });
}
