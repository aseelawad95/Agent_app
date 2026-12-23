import 'package:agent_app/core/constants/api_urls.dart';
import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/favorite/data/models/favorite_model.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';



abstract class FavoriteApiService {
  Future<Either<Failure, List<FavoriteModel>>> getFavoritesByUserId(String userId);
   Future<Either<Failure, bool>> toggleFavorite(int id, String userId);
}

class FavoriteApiServiceImp extends FavoriteApiService{
 @override
  Future<Either<Failure, List<FavoriteModel>>> getFavoritesByUserId(String userId) async {
    try {
      final response = await sl<DioClient>().get(ApiUrls.favoritesByUserId(userId));
         print(userId);
      final List<FavoriteModel> favorites = (response.data['data'] as List)
          .map((json) => FavoriteModel.fromJson(json))
          .toList();

      return Right(favorites);
    } on DioException catch (e) {
      return Left(ServerFailure(e.response?.data['message'] ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
Future<Either<Failure, bool>> toggleFavorite(int id, String userId) async {
  try {
    final response = await sl<DioClient>().post(
      ApiUrls.favoriteToggle(id, userId),
    );

    final bool isFavorited = response.data['isFavorited'] as bool;

    return Right(isFavorited);
  } on DioException catch (e) {
    print('Status code: ${e.response?.statusCode}');
    print('Response data: ${e.response?.data}');
    print('Response data type: ${e.response?.data.runtimeType}');
    return Left(ServerFailure(e.message ?? 'Unknown error'));
  } catch (e) {
    return Left(ServerFailure(e.toString()));
  }

  }

}