import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/appointments/data/source/appointment_api_service.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:agent_app/features/appointments/domain/repository/appointment_repo.dart';
import 'package:dartz/dartz.dart';

class AppointmentRepositoryImpl extends AppointmentRepository {
  final AppointmentApiService appointmentApiService;
  AppointmentRepositoryImpl(this.appointmentApiService);

  @override
  Future<Either<Failure, List<AppointmentEntity>>> getAppointments() async {
    final result = await appointmentApiService.getAppointments();
    return result.fold(
      (failure) => Left(failure),
      (models) => Right(models.map((model) => model.toEntity()).toList()),
    );
  }

  @override
  Future<Either<Failure, AppointmentEntity>> getAppointmentById(int id) async {
    final result = await appointmentApiService.getAppointmentById(id);
    return result.fold(
      (failure) => Left(failure),
      (model) => Right(model.toEntity()),
    );
  }

  @override
  Future<Either<Failure, bool>> changeStatus(int id, AppointmentStatus status) {
    return appointmentApiService.changeStatus(id, status.apiName);
  }
}