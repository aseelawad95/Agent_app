import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/domain/repository/appointment_repo.dart';

import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';

class GetAppointmentsUseCase
    implements UseCase<Either<Failure, List<AppointmentEntity>>, dynamic> {
  @override
  Future<Either<Failure, List<AppointmentEntity>>> call({dynamic param}) {
    return sl<AppointmentRepository>().getAppointments();
  }
}

class GetAppointmentByIdUseCase
    implements UseCase<Either<Failure, AppointmentEntity>, int> {
  @override
  Future<Either<Failure, AppointmentEntity>> call({int? param}) {
    return sl<AppointmentRepository>().getAppointmentById(param!);
  }
}

class ChangeStatusParams {
  final int id;
  final AppointmentStatus status;

  const ChangeStatusParams({required this.id, required this.status});
}

class ChangeAppointmentStatusUseCase
    implements UseCase<Either<Failure, bool>, ChangeStatusParams> {
  @override
  Future<Either<Failure, bool>> call({ChangeStatusParams? param}) {
    return sl<AppointmentRepository>().changeStatus(param!.id, param.status);
  }
}