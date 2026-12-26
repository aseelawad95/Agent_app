import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/message/domain/entities/conversation_entity.dart';
import 'package:agent_app/features/message/domain/repository/message_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class GetConversationsUseCase
    implements UseCase<Either<Failure, List<ConversationEntity>>, dynamic> {
  @override
  Future<Either<Failure, List<ConversationEntity>>> call({dynamic param}) {
    return sl<MessageRepository>().getConversations();
  }
}