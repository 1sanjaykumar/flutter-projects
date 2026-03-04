// lib/models/question.dart

class Question {
  final String id;
  final int year;
  final String exam;
  final String questionText;
  final String topic;

  Question({
    required this.id,
    required this.year,
    required this.exam,
    required this.questionText,
    required this.topic,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['_id'],
      year: json['Year'],
      exam: json['Exam'],
      questionText: json['Question_Text'],
      topic: json['Topic'],
    );
  }
}