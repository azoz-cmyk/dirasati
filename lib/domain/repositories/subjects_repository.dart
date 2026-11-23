import '../entities/subject.dart';

abstract interface class SubjectsRepository {
  Future<Subject> addSubject({
    required String name,
    String? description,
  });

  Stream<List<Subject>> watchAllSubjects();

  Future<void> updateSubject(Subject subject);

  Future<void> deleteSubject(String id);
}