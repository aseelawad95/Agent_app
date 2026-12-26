import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/notification/data/source/notification_apiservice.dart';
import 'package:agent_app/features/notification/domain/entities/notification_entity.dart';
import 'package:agent_app/features/notification/domain/repository/notification_repo.dart';
import 'package:dartz/dartz.dart';


class  NotificationRepositoryImpl extends  NotificationRepository {
   final  NotificationApiService notificationApiService;
  
NotificationRepositoryImpl(this.notificationApiService);

  @override
  Future<Either<Failure, List<NotificationEntity>>> getAllNotification() async {
    final result = await notificationApiService.getAllNotifications();
  
   return result.fold(
      (failure) => Left(failure),
      (propertyModels) {
        final notifications = propertyModels.map((model) => model.toEntity()).toList();
        return Right(notifications); 
      },
    );
  }


}