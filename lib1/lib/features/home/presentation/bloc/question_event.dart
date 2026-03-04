part of 'question_bloc.dart';

abstract class QuestionEvent extends Equatable {
  const QuestionEvent();

  @override
  List<Object> get props => [];
}

class GetQuestionsForSubjectAndUnit extends QuestionEvent {
  final String subject;
  final int unit;

  const GetQuestionsForSubjectAndUnit({required this.subject, required this.unit});

  @override
  List<Object> get props => [subject, unit];
}