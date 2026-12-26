import 'package:agent_app/features/notification/domain/entities/notification_entity.dart';
import 'package:agent_app/features/notification/domain/usecase/get_all_notification_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';


part 'get_notification_state.dart';

class GetNotificationCubit extends Cubit<GetNotificationState> {
  final NotificationUseCase notificationUseCase;

  List<NotificationEntity> _items = [];

  GetNotificationCubit(this.notificationUseCase)
      : super(GetNotificationInitial());

  Future<void> getAllNotification() async {
    emit(GetNotificationLoading());

    final result = await notificationUseCase.call();

    result.fold(
      (failure) => emit(GetNotificationError(failure.message.toString())),
      (list) {
        _items = list;
        emit(GetNotificationLoaded(list));
      },
    );
  }

  Future<void> refresh() async {
    final result = await notificationUseCase.call();

    result.fold(
      (failure) => debugPrint('NOTIF refresh failed: ${failure.message}'),
      (list) {
        _items = list;
        emit(GetNotificationLoaded(list));
      },
    );
  }

  void addIncoming(NotificationEntity notification) {
    if (_items.any((n) => n.id == notification.id)) return;

    _items = [notification, ..._items];
    emit(GetNotificationLoaded(_items));
  }
}