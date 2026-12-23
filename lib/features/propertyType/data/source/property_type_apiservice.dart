import 'package:agent_app/core/constants/api_urls.dart';
import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/propertyType/data/models/property_type_model.dart';
import 'package:agent_app/service_locator.dart' show sl;
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';



abstract class PropertyTypeApiService {
Future<Either<Failure, List<PropertyTypeModel>>> getAllPropertyType();
}

class PropertyTypeApiServiceImp extends PropertyTypeApiService{
  @override
  Future<Either<Failure, List<PropertyTypeModel>>> getAllPropertyType() async {
   try {
      final response = await sl<DioClient>().get(ApiUrls.propertyType);

     final List<PropertyTypeModel> propertyTypes = (response.data['data'] as List)
    .map((json) => PropertyTypeModel.fromJson(json))
    .toList();

      return Right(propertyTypes);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  
  }

}