import 'package:equatable/equatable.dart';

class Question extends Equatable {
  final String id;
  final int year;
  final String exam;
  final unit;
  final String subject;
  final String branch;
  final int questionNumber;
  final String part;
  final String questionText;
  final String topic;

  const Question({
    required this.id,
    required this.year,
    required this.exam,
    required this.unit,
    required this.subject,
    required this.branch,
    required this.questionNumber,
    required this.part,
    required this.questionText,
    required this.topic,
  });

  @override
  List<Object?> get props => [
    id,
    year,
    exam,
    unit,
    subject,
    branch,
    questionNumber,
    part,
    questionText,
    topic,
  ];
}