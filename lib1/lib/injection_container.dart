

import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'features/home/data/repository/question_repository_impl.dart';
import 'features/home/domain/repository/question_repository.dart';
import 'features/home/domain/usecases/get_question_by_subject_and_unit.dart';
import 'features/home/presentation/bloc/question_bloc.dart';

final sl = GetIt.instance; // sl = service locator

Future<void> init() async {
  // Features - Question
  sl.registerFactory(
        () => QuestionBloc(
      getQuestions: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetQuestionsBySubjectAndUnit(sl()));

  // Repository
  sl.registerLazySingleton<QuestionRepository>(
        () => QuestionRepositoryImpl(
      client: sl(),
    ),
  );

  // External
  sl.registerLazySingleton(() => http.Client());
}