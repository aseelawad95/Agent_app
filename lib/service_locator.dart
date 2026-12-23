import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/auth/data/repository/auth_repo_imp.dart';
import 'package:agent_app/features/auth/data/source/auth_service.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/features/auth/domain/usecase/login.dart';
import 'package:agent_app/features/auth/domain/usecase/sendCode.dart';
import 'package:agent_app/features/auth/domain/usecase/signup.dart';
import 'package:agent_app/features/auth/domain/usecase/verify_code.dart';
import 'package:agent_app/features/favorite/data/repository/favorite_repo_imp.dart';
import 'package:agent_app/features/favorite/data/source/favorite_api_service.dart';
import 'package:agent_app/features/favorite/domain/repository/favorite_repo.dart';
import 'package:agent_app/features/favorite/domain/usecase/favorite_usecase.dart';
import 'package:agent_app/features/favorite/domain/usecase/toggle_favorite_usecase.dart';
import 'package:agent_app/features/favorite/presentation/bloc/getFavoriteUser/get_favorite_user_cubit.dart';
import 'package:agent_app/features/favorite/presentation/bloc/toggleFavorite/toggle_favorite_cubit.dart';
import 'package:agent_app/features/property/data/repository/property_repo_imp.dart';
import 'package:agent_app/features/property/data/source/property_api_service.dart';
import 'package:agent_app/features/property/domain/repository/property_repo.dart';
import 'package:agent_app/features/property/domain/usecase/property_details_usecase.dart';
import 'package:agent_app/features/property/domain/usecase/property_usecase.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/bloc/propertyDetails/property_details_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void setupServiceLocator() {

  sl.registerSingleton<DioClient>(DioClient());

 // Services
  sl.registerSingleton<AuthApiService>(AuthApiServiceImpl());
  sl.registerSingleton<PropertyApiService>(PropertyApiServiceImp());
  sl.registerSingleton<FavoriteApiService>(FavoriteApiServiceImp());




   // Repositories
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl(),);
  sl.registerSingleton<PropertyRepository>(PropertyRepositoryImpl(sl<PropertyApiService>()),);
  sl.registerSingleton<FavoriteRepository>(FavoriteRepositoryImpl(sl<FavoriteApiService>()),);


  // Usecases
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase());
  sl.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase());
  sl.registerLazySingleton<SendCodeUseCase>(() => SendCodeUseCase());
  sl.registerLazySingleton<VerifyCodeUseCase>(() => VerifyCodeUseCase());
  sl.registerLazySingleton<PropertyDetailsUseCase>(() => PropertyDetailsUseCase());
  sl.registerLazySingleton<PropertyUseCase>(() => PropertyUseCase());
  sl.registerLazySingleton<ToggleFavoriteUseCase>(() => ToggleFavoriteUseCase());



  //cubits
    sl.registerLazySingleton<ToggleFavoriteCubit>(() => ToggleFavoriteCubit(sl()));
     sl.registerFactory<GetPropertyCubit>(() => GetPropertyCubit(sl<PropertyUseCase>()),);
  sl.registerFactory<GetFavoriteUserCubit>(() => GetFavoriteUserCubit(sl<GetFavoritesByUserIdUseCase>()),);
   sl.registerFactory<PropertyDetailsCubit>(() => PropertyDetailsCubit(sl<PropertyDetailsUseCase>()),);
  

}