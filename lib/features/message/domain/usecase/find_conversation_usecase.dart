



import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/message/domain/entities/find_conversation.dart';
import 'package:agent_app/features/message/domain/repository/message_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class FindConversationIdUseCase
    implements UseCase<Either<Failure, int?>, FindConversationParams> {
  @override
  Future<Either<Failure, int?>> call({FindConversationParams? param}) {
    return sl<MessageRepository>().findConversationId(
      propertyId: param!.propertyId,
      otherUserId: param.otherUserId,
    );
  }
}