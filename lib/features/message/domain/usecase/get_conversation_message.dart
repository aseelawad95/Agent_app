import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/message/domain/entities/message_entity.dart';
import 'package:agent_app/features/message/domain/repository/message_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class GetConversationMessagesUseCase
    implements UseCase<Either<Failure, List<MessageEntity>>, int> {
  @override
  Future<Either<Failure, List<MessageEntity>>> call({int? param}) {
    return sl<MessageRepository>().getConversationMessages(param!);
  }
}