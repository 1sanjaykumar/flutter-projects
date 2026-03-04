import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import '../../../../core/error/failure.dart'; // Assuming your Failure is here
import '../../domain/entity/question.dart'; // Import the entity
import '../../domain/entity/question_topic.dart'; // Import the entity
import '../../domain/repository/question_repository.dart';
import '../models/question_model.dart'; // Import the model
import '../models/question_topic.dart';

class QuestionRepositoryImpl implements QuestionRepository {
  final http.Client client;

  QuestionRepositoryImpl({required this.client});

  @override
  Future<Either<Failure, List<QuestionTopic>>> getQuestionsBySubjectAndUnit(
      String subject, int unit) async {
    final encodedSubject = Uri.encodeComponent(subject);
    final url = 'http://localhost:5000/api/questions/by-subject?subject=$encodedSubject&unit=$unit';

    try {
      final response = await client.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final List<QuestionTopic> questionTopics = jsonList
            .map((json) => QuestionTopicModel.fromJson(json).toEntity()) // Use the model to parse, then convert to entity
            .toList();
        return Right(questionTopics);
      } else {
        return Left(ServerFailure(message: 'Failed to load questions: ${response.statusCode}'));
      }
    } catch (e) {
      return Left(ServerFailure(message: 'Network error: $e'));
    }
  }
}

// Extension to convert Model to Entity
// This extension is on QuestionTopicModel, and it should return a QuestionTopic entity.
extension QuestionTopicModelToEntity on QuestionTopicModel {
  QuestionTopic toEntity() {
    return QuestionTopic(
      topic: topic,
      count: count,
      questions: questions.map((q) => q.toEntity()).toList(), // Here, 'q' is a QuestionModel, so it maps to a Question entity
    );
  }
}

// This extension is on QuestionModel, and it should return a Question entity.
extension QuestionModelToEntity on QuestionModel {
  Question toEntity() {
    return Question(
      id: id.toString(),
      year: year,
      exam: exam,
      unit: unit,
      subject: subject,
      branch: branch,
      questionNumber: questionNumber,
      part: part,
      questionText: questionText,
      topic: topic,
    );
  }
}