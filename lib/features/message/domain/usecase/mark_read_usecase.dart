import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/message/domain/repository/message_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class MarkAsReadUseCase implements UseCase<Either<Failure, Unit>, int> {
  @override
  Future<Either<Failure, Unit>> call({int? param}) {
    return sl<MessageRepository>().markAsRead(param!);
  }
}