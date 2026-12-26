import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/notification/domain/entities/notification_entity.dart';
import 'package:agent_app/features/notification/domain/repository/notification_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';



class NotificationUseCase implements UseCase<Either<Failure, List<NotificationEntity>>, void> {
  @override
  Future<Either<Failure, List<NotificationEntity>>> call({void param}) async {
    return sl<NotificationRepository>().getAllNotification();
  }
}