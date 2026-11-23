
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import 'package:flutter_application_1/data/database/app_database.dart';

void main() {
  late AppDatabase database;

  setUp(() {
    database = AppDatabase.forTesting(
      NativeDatabase.memory(),
    );
  });

  tearDown(() async {
    await database.close();
  });

  // اختبار إضافة مادة دراسية وقراءتها
  test('إضافة مادة دراسية وقراءتها', () async {
    final now = DateTime.now();

    await database.into(database.subjects).insert(
      SubjectsCompanion.insert(
        id: 'subject-1',
        name: 'قواعد البيانات',
        description: const Value('مادة اختبارية'),
        createdAt: now,
        updatedAt: now,
      ),
    );

    final subjects = await database.select(database.subjects).get();

    expect(subjects.length, 1);
    expect(subjects.first.name, 'قواعد البيانات');
    expect(subjects.first.description, 'مادة اختبارية');
  });

  // اختبار تعديل مادة دراسية
  test('تعديل مادة دراسية', () async {
    final now = DateTime.now();

    await database.into(database.subjects).insert(
      SubjectsCompanion.insert(
        id: 'subject-2',
        name: 'الرياضيات',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await (database.update(database.subjects)
          ..where((table) => table.id.equals('subject-2')))
        .write(
      SubjectsCompanion(
        name: const Value('الرياضيات المتقدمة'),
        updatedAt: Value(DateTime.now()),
      ),
    );

    final subject = await (database.select(database.subjects)
          ..where((table) => table.id.equals('subject-2')))
        .getSingle();

    expect(subject.name, 'الرياضيات المتقدمة');
  });

  // اختبار حذف مادة دراسية
  test('حذف مادة دراسية', () async {
    final now = DateTime.now();

    await database.into(database.subjects).insert(
      SubjectsCompanion.insert(
        id: 'subject-3',
        name: 'الفيزياء',
        createdAt: now,
        updatedAt: now,
      ),
    );

    await (database.delete(database.subjects)
          ..where((table) => table.id.equals('subject-3')))
        .go();

    final subjects = await database.select(database.subjects).get();

    expect(subjects, isEmpty);
  });
}
