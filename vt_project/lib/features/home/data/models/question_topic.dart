// lib/data/models/question_topic_model.dart
import 'question_model.dart'; // <--- Make sure this import is correct

class QuestionTopicModel {
  final String topic;
  final int count;
  final List<QuestionModel> questions; // <--- This should be a list of QuestionModel

  QuestionTopicModel({
    required this.topic,
    required this.count,
    required this.questions,
  });

  factory QuestionTopicModel.fromJson(Map<String, dynamic> json) {
    var questionsFromJson = json['questions'] as List;
    List<QuestionModel> questionList = questionsFromJson.map((i) => QuestionModel.fromJson(i)).toList();

    return QuestionTopicModel(
      topic: json['topic'],
      count: json['count'],
      questions: questionList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'topic': topic,
      'count': count,
      'questions': questions.map((e) => e.toJson()).toList(),
    };
  }
}