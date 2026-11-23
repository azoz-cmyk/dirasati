
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/subject.dart' as domain;
import '../../domain/repositories/subjects_repository.dart'
    as contract;
import '../database/app_database.dart' as db;

class SubjectsRepositoryImpl implements contract.SubjectsRepository {
  final db.AppDatabase _database;

  static const Uuid _uuid = Uuid();

  SubjectsRepositoryImpl(this._database);

  @override
  Future<domain.Subject> addSubject({
    required String name,
    String? description,
  }) async {
    final now = DateTime.now();

    final subject = domain.Subject(
      id: _uuid.v4(),
      name: name.trim(),
      description: description,
      createdAt: now,
      updatedAt: now,
    );

    await _database.into(_database.subjects).insert(
      db.SubjectsCompanion.insert(
        id: subject.id,
        name: subject.name,
        description: Value(subject.description),
        createdAt: subject.createdAt,
        updatedAt: subject.updatedAt,
      ),
    );

    return subject;
  }

  @override
  Stream<List<domain.Subject>> watchAllSubjects() {
    return (_database.select(_database.subjects)
          ..orderBy([
            (table) => OrderingTerm.asc(table.createdAt),
          ]))
        .watch()
        .map((rows) => rows.map(_mapToDomain).toList());
  }

  domain.Subject _mapToDomain(db.Subject row) {
    return domain.Subject(
      id: row.id,
      name: row.name,
      description: row.description,
      createdAt: row.createdAt,
      updatedAt: row.updatedAt,
    );
  }

  @override
  Future<void> updateSubject(domain.Subject subject) async {
    await (_database.update(_database.subjects)
          ..where((table) => table.id.equals(subject.id)))
        .write(
      db.SubjectsCompanion(
        name: Value(subject.name.trim()),
        description: Value(subject.description),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> deleteSubject(String id) async {
    await (_database.delete(_database.subjects)
          ..where((table) => table.id.equals(id)))
        .go();
  }
}
