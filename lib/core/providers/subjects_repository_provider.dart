
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/subjects_repository.dart';
import '../../domain/repositories/subjects_repository.dart';

import 'database_provider.dart';

// مزود مستودع المواد الدراسية
final subjectsRepositoryProvider = Provider<SubjectsRepository>((ref) {
  final database = ref.watch(appDatabaseProvider);

  return SubjectsRepositoryImpl(database);
});
