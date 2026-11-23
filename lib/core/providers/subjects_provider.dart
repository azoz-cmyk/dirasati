
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/subject.dart';
import 'subjects_repository_provider.dart';

// مراقبة قائمة المواد الدراسية
final subjectsProvider = StreamProvider<List<Subject>>((ref) {
  final repository = ref.watch(subjectsRepositoryProvider);

  return repository.watchAllSubjects();
});
