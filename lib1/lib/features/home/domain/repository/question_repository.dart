

import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entity/question_topic.dart';

abstract class QuestionRepository {
  Future<Either<Failure, List<QuestionTopic>>> getQuestionsBySubjectAndUnit(
      String subject, int unit);
}