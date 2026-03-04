class QuestionModel {
  final String id;
  final int year;
  final String exam;
  final int unit;
  final String subject;
  final String branch;
  final int questionNumber;
  final String part;
  final String questionText;
  final String topic;

  QuestionModel({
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

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['_id'],
      year: json['Year'],
      exam: json['Exam'],
      unit: json['Unit'],
      subject: json['Subject'],
      branch: json['Branch'],
      questionNumber: json['Question_Number'],
      part: json['Part'],
      questionText: json['Question_Text'],
      topic: json['Topic'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'Year': year,
      'Exam': exam,
      'Unit': unit,
      'Subject': subject,
      'Branch': branch,
      'Question_Number': questionNumber,
      'Part': part,
      'Question_Text': questionText,
      'Topic': topic,
    };
  }
}