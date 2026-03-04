import 'package:equatable/equatable.dart';
import 'question.dart';

class QuestionTopic extends Equatable {
  final String topic;
  final int count;
  final List<Question> questions;

  const QuestionTopic({
    required this.topic,
    required this.count,
    required this.questions,
  });

  @override
  List<Object?> get props => [topic, count, questions];
}