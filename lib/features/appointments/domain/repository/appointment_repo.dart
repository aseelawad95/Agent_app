import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/appointments/domain/entities/appointment.dart';
import 'package:dartz/dartz.dart';

abstract class AppointmentRepository {
  Future<Either<Failure, List<AppointmentEntity>>> getAppointments();
  Future<Either<Failure, AppointmentEntity>> getAppointmentById(int id);
  Future<Either<Failure, bool>> changeStatus(int id, AppointmentStatus status);
}