// lib/models/topic.dart

import 'question.dart';

class Topic {
  final String name;
  final int count;
  final List<Question> questions;

  Topic({
    required this.name,
    required this.count,
    required this.questions,
  });

  factory Topic.fromJson(Map<String, dynamic> json) {
    var questionList = json['questions'] as List;
    List<Question> parsedQuestions = questionList.map((q) => Question.fromJson(q)).toList();

    return Topic(
      name: json['topic'],
      count: json['count'],
      questions: parsedQuestions,
    );
  }
}