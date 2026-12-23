import 'package:agent_app/core/constants/api_urls.dart';
import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/property/data/models/location_model.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';



abstract class LocationApiService {
Future<Either<Failure, List<LocationModel>>> getAllLocations();
}

class LocationApiServiceImp extends LocationApiService{
  @override
  Future<Either<Failure, List<LocationModel>>> getAllLocations() async {
   try {
      final response = await sl<DioClient>().get(ApiUrls.locations);

     final List<LocationModel> locations = (response.data['data'] as List)
    .map((json) => LocationModel.fromJson(json))
    .toList();

      return Right(locations);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  
  }

}