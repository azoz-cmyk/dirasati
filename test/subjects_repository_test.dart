
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';

import 'package:flutter_application_1/data/database/app_database.dart';
import 'package:flutter_application_1/data/repositories/subjects_repository.dart';
import 'package:flutter_application_1/domain/entities/subject.dart' as domain;

void main() {
  late AppDatabase database;
  late SubjectsRepositoryImpl repository;

  setUp(() {
    database = AppDatabase.forTesting(
      NativeDatabase.memory(),
    );

    repository = SubjectsRepositoryImpl(database);
  });

  tearDown(() async {
    await database.close();
  });

  // اختبار إضافة مادة دراسية
  test('إضافة مادة دراسية باستخدام Repository', () async {
    final subject = await repository.addSubject(
      name: 'قواعد البيانات',
      description: 'مادة اختبارية',
    );

    expect(subject.name, 'قواعد البيانات');
    expect(subject.description, 'مادة اختبارية');
    expect(subject.id, isNotEmpty);
  });

  // اختبار قراءة المواد الدراسية
  test('قراءة المواد الدراسية باستخدام Stream', () async {
    await repository.addSubject(
      name: 'الرياضيات',
    );

    final subjects = await repository.watchAllSubjects().first;

    expect(subjects.length, 1);
    expect(subjects.first.name, 'الرياضيات');
  });

  // اختبار تعديل مادة دراسية
  test('تعديل مادة دراسية باستخدام Repository', () async {
    final subject = await repository.addSubject(
      name: 'الفيزياء',
    );

    final updatedSubject = domain.Subject(
      id: subject.id,
      name: 'الفيزياء المتقدمة',
      description: subject.description,
      createdAt: subject.createdAt,
      updatedAt: DateTime.now(),
    );

    await repository.updateSubject(updatedSubject);

    final subjects = await repository.watchAllSubjects().first;

    expect(subjects.first.name, 'الفيزياء المتقدمة');
  });

  // اختبار حذف مادة دراسية
  test('حذف مادة دراسية باستخدام Repository', () async {
    final subject = await repository.addSubject(
      name: 'الكيمياء',
    );

    await repository.deleteSubject(subject.id);

    final subjects = await repository.watchAllSubjects().first;

    expect(subjects, isEmpty);
  });
}
