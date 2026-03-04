

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entity/question_topic.dart';
import '../../domain/usecases/get_question_by_subject_and_unit.dart';

part 'question_event.dart';
part 'question_state.dart';

const String SERVER_FAILURE_MESSAGE = 'Server Failure';
const String CACHE_FAILURE_MESSAGE = 'Cache Failure';
const String INVALID_INPUT_FAILURE_MESSAGE = 'Invalid Input - The parameters were invalid.';

class QuestionBloc extends Bloc<QuestionEvent, QuestionState> {
  final GetQuestionsBySubjectAndUnit getQuestions;

  QuestionBloc({required this.getQuestions}) : super(QuestionInitial()) {
    on<GetQuestionsForSubjectAndUnit>(_onGetQuestionsForSubjectAndUnit);
  }

  void _onGetQuestionsForSubjectAndUnit(
      GetQuestionsForSubjectAndUnit event,
      Emitter<QuestionState> emit,
      ) async {
    emit(QuestionLoading());
    final failureOrQuestions = await getQuestions(
      Params(subject: event.subject, unit: event.unit),
    );

    failureOrQuestions.fold(
          (failure) => emit(QuestionError(message: _mapFailureToMessage(failure))),
          (questionTopics) => emit(QuestionLoaded(questionTopics: questionTopics)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return (failure as ServerFailure).message;
      case CacheFailure:
        return CACHE_FAILURE_MESSAGE;
      default:
        return 'Unexpected Error';
    }
  }
}