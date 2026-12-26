import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/notification/domain/entities/notification_entity.dart';
import 'package:dartz/dartz.dart';



abstract class NotificationRepository {
    Future<Either<Failure, List<NotificationEntity>>> getAllNotification();
    
}