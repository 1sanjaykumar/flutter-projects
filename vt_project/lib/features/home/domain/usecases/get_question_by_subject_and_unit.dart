
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../entity/question_topic.dart';
import '../repository/question_repository.dart';

class GetQuestionsBySubjectAndUnit {
  final QuestionRepository repository;

  GetQuestionsBySubjectAndUnit(this.repository);

  Future<Either<Failure, List<QuestionTopic>>> call(Params params) async {
    return await repository.getQuestionsBySubjectAndUnit(params.subject, params.unit);
  }
}

class Params extends Equatable {
  final String subject;
  final int unit;

  const Params({required this.subject, required this.unit});

  @override
  List<Object?> get props => [subject, unit];
}