import 'package:agent_app/core/constants/api_urls.dart';
import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/appointments/data/models/appointment_model.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

abstract class AppointmentApiService {
  Future<Either<Failure, List<AppointmentModel>>> getAppointments();
  Future<Either<Failure, AppointmentModel>> getAppointmentById(int id);
  Future<Either<Failure, bool>> changeStatus(int id, String status);
}

class AppointmentApiServiceImp extends AppointmentApiService {
  @override
  Future<Either<Failure, List<AppointmentModel>>> getAppointments() {
    return _guard(() async {
      final response = await sl<DioClient>().get(ApiUrls.appointment);
      return (response.data['data'] as List)
          .map((json) => AppointmentModel.fromJson(json))
          .toList();
    });
  }

  @override
  Future<Either<Failure, AppointmentModel>> getAppointmentById(int id) {
    return _guard(() async {
      final response = await sl<DioClient>().get(ApiUrls.appointmentById(id));
      return AppointmentModel.fromJson(response.data['data'] ?? response.data);
    });
  }

  @override
  Future<Either<Failure, bool>> changeStatus(int id, String status) {
    return _guard(() async {
      await sl<DioClient>().patch(
        ApiUrls.appointmentStatus(id),
        data: {'status': status},
      );
      return true;
    });
  }

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() request) async {
    try {
      return Right(await request());
    } on DioException catch (e) {
      print('Sent: ${e.requestOptions.data}');
      print('Response: ${e.response?.data}');

      final data = e.response?.data;
      final message = data is Map ? data['message'] : null;
      return Left(ServerFailure(message ?? e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}