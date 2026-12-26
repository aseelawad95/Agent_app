import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/message/domain/entities/message_entity.dart';
import 'package:agent_app/features/message/domain/entities/send_message.dart';
import 'package:agent_app/features/message/domain/repository/message_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';

class SendMessageUseCase
    implements UseCase<Either<Failure, MessageEntity>, SendMessageParams> {
  @override
  Future<Either<Failure, MessageEntity>> call({SendMessageParams? param}) {
    return sl<MessageRepository>().sendMessage(param!);
  }
}