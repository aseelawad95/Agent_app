import 'package:agent_app/core/network/dio_client.dart';
import 'package:agent_app/features/appointments/data/repository/appointment_repo_impl.dart';
import 'package:agent_app/features/appointments/data/source/appointment_api_service.dart';
import 'package:agent_app/features/appointments/domain/repository/appointment_repo.dart';
import 'package:agent_app/features/appointments/domain/usecase/appointment_usecase.dart';
import 'package:agent_app/features/auth/data/repository/auth_repo_imp.dart';
import 'package:agent_app/features/auth/data/source/auth_service.dart';
import 'package:agent_app/features/auth/domain/repository/auth_repo.dart';
import 'package:agent_app/features/auth/domain/usecase/google_login.dart';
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
import 'package:agent_app/features/location/data/repository/location_repo_impl.dart';
import 'package:agent_app/features/location/data/source/location_apiservice.dart';
import 'package:agent_app/features/location/domain/repository/location_repo.dart';
import 'package:agent_app/features/location/domain/usecase/location_usecase.dart';
import 'package:agent_app/features/location/presentation/bloc/getlocation/getlocation_cubit.dart';
import 'package:agent_app/features/message/data/repository/message_repo_imp.dart';
import 'package:agent_app/features/message/data/source/message_api_service.dart';
import 'package:agent_app/features/message/domain/repository/message_repo.dart';
import 'package:agent_app/features/message/domain/usecase/find_conversation_usecase.dart';
import 'package:agent_app/features/message/domain/usecase/get_conversation_message.dart';
import 'package:agent_app/features/message/domain/usecase/get_conversation_usecase.dart';
import 'package:agent_app/features/message/domain/usecase/mark_read_usecase.dart';
import 'package:agent_app/features/message/domain/usecase/send_message_usecase.dart';
import 'package:agent_app/features/notification/data/repository/notification_repo_impl.dart';
import 'package:agent_app/features/notification/data/source/notification_apiservice.dart';
import 'package:agent_app/features/notification/domain/repository/notification_repo.dart';
import 'package:agent_app/features/notification/domain/usecase/get_all_notification_usecase.dart';
import 'package:agent_app/features/notification/presentation/bloc/get_notification/get_notification_cubit.dart';
import 'package:agent_app/features/profile/data/repository/profile_repo_impl.dart';
import 'package:agent_app/features/profile/data/source/profile_api_service.dart';
import 'package:agent_app/features/profile/domain/repository/profile_repo.dart';
import 'package:agent_app/features/profile/domain/usecase/edit_user_usecase.dart';
import 'package:agent_app/features/profile/domain/usecase/profile_usecase.dart';
import 'package:agent_app/features/profile/presentation/bloc/editUser/edit_user_cubit.dart';
import 'package:agent_app/features/profile/presentation/bloc/get_userby_id/get_userby_id_cubit.dart';
import 'package:agent_app/features/property/data/repository/property_repo_imp.dart';
import 'package:agent_app/features/property/data/source/property_api_service.dart';
import 'package:agent_app/features/property/domain/repository/property_repo.dart';
import 'package:agent_app/features/property/domain/usecase/create_property_usecase.dart';
import 'package:agent_app/features/property/domain/usecase/property_details_usecase.dart';
import 'package:agent_app/features/property/domain/usecase/property_usecase.dart';
import 'package:agent_app/features/property/presentation/bloc/createproperty/createproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/bloc/getproperty/getproperty_cubit.dart';
import 'package:agent_app/features/property/presentation/bloc/propertyDetails/property_details_cubit.dart';
import 'package:agent_app/features/propertyType/data/repository/property_type_repo_imp.dart';
import 'package:agent_app/features/propertyType/data/source/property_type_apiservice.dart';
import 'package:agent_app/features/propertyType/domain/repository/property_type_repo.dart';
import 'package:agent_app/features/propertyType/domain/usecase/property_type_usecase.dart';
import 'package:agent_app/features/propertyType/presentation/bloc/property_type_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void setupServiceLocator() {

  sl.registerSingleton<DioClient>(DioClient());

 // Services
  sl.registerSingleton<AuthApiService>(AuthApiServiceImpl());
  sl.registerSingleton<PropertyApiService>(PropertyApiServiceImp());
  sl.registerSingleton<FavoriteApiService>(FavoriteApiServiceImp());
  sl.registerSingleton<PropertyTypeApiService>(PropertyTypeApiServiceImp());
  sl.registerSingleton<LocationApiService>(LocationApiServiceImp());
  sl.registerSingleton<ProfileApiService>(ProfileApiServiceImp());
  sl.registerSingleton<AppointmentApiService>(AppointmentApiServiceImp());
  sl.registerSingleton<NotificationApiService>(NotificationApiServiceImp());
  sl.registerLazySingleton<MessageApiService>(() => MessageApiServiceImpl());









   // Repositories
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl(),);
  sl.registerSingleton<PropertyRepository>(PropertyRepositoryImpl(sl<PropertyApiService>()),);
  sl.registerSingleton<FavoriteRepository>(FavoriteRepositoryImpl(sl<FavoriteApiService>()),);
  sl.registerSingleton<PropertyTypeRepository>(PropertyTypeRepositoryImpl(sl<PropertyTypeApiService>()),);
  sl.registerSingleton<LocationRepository>(LocationRepositoryImpl(sl<LocationApiService>()),);
  sl.registerSingleton<ProfileRepository>(UserRepositoryImpl(sl<ProfileApiService>()));
  sl.registerSingleton<AppointmentRepository>(AppointmentRepositoryImpl(sl<AppointmentApiService>()),);
  sl.registerSingleton<NotificationRepository>(NotificationRepositoryImpl(sl<NotificationApiService>()));
  sl.registerLazySingleton<MessageRepository>(() => MessageRepositoryImpl(sl<MessageApiService>()));


    



  // Usecases
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase());
  sl.registerLazySingleton<SignUpUseCase>(() => SignUpUseCase());
  sl.registerLazySingleton<SendCodeUseCase>(() => SendCodeUseCase());
  sl.registerLazySingleton<VerifyCodeUseCase>(() => VerifyCodeUseCase());
  sl.registerLazySingleton<PropertyDetailsUseCase>(() => PropertyDetailsUseCase());
  sl.registerLazySingleton<PropertyUseCase>(() => PropertyUseCase());
  sl.registerLazySingleton<ToggleFavoriteUseCase>(() => ToggleFavoriteUseCase());
  sl.registerLazySingleton<PropertyTypeUseCase>(() => PropertyTypeUseCase());
  sl.registerLazySingleton<CreatePropertyUseCase>(() => CreatePropertyUseCase());
  sl.registerLazySingleton<LocationUseCase>(() => LocationUseCase());
  sl.registerLazySingleton<EditUserUseCase>(() => EditUserUseCase());
  sl.registerLazySingleton<GetUserByIdUseCase>(() => GetUserByIdUseCase());
  sl.registerLazySingleton<GetFavoritesByUserIdUseCase>(() => GetFavoritesByUserIdUseCase());
  sl.registerSingleton(GetAppointmentsUseCase());
sl.registerSingleton(GetAppointmentByIdUseCase());
sl.registerSingleton(ChangeAppointmentStatusUseCase());
sl.registerLazySingleton<NotificationUseCase>(() => NotificationUseCase());
 sl.registerLazySingleton<SendMessageUseCase>(() => SendMessageUseCase());
    sl.registerLazySingleton<GetConversationsUseCase>(() => GetConversationsUseCase());
    sl.registerLazySingleton<GetConversationMessagesUseCase>(() => GetConversationMessagesUseCase());
    sl.registerLazySingleton<MarkAsReadUseCase>(() => MarkAsReadUseCase());
     sl.registerLazySingleton<FindConversationIdUseCase>(() => FindConversationIdUseCase());
     sl.registerLazySingleton<GoogleLoginUseCase>(() => GoogleLoginUseCase());
    





  //cubits
    sl.registerLazySingleton<ToggleFavoriteCubit>(() => ToggleFavoriteCubit(sl()));
   sl.registerFactory<GetPropertyCubit>(() => GetPropertyCubit(sl<PropertyUseCase>()),);
  sl.registerFactory<GetFavoriteUserCubit>(() => GetFavoriteUserCubit(sl<GetFavoritesByUserIdUseCase>()),);
   sl.registerFactory<PropertyDetailsCubit>(() => PropertyDetailsCubit(sl<PropertyDetailsUseCase>()),);
  sl.registerFactory<PropertyTypeCubit>(() => PropertyTypeCubit(sl<PropertyTypeUseCase>()),);
  sl.registerFactory<CreatepropertyCubit>(() => CreatepropertyCubit(sl<CreatePropertyUseCase>()),);
  sl.registerFactory<GetlocationCubit>(() => GetlocationCubit(sl<LocationUseCase>()),);
  sl.registerFactory<EditUserCubit>(() => EditUserCubit(sl<EditUserUseCase>()),);
   sl.registerFactory<GetUserbyIdCubit>(() => GetUserbyIdCubit(sl<GetUserByIdUseCase>()),);
    sl.registerLazySingleton<GetNotificationCubit>(() => GetNotificationCubit(sl<NotificationUseCase>()),);


  

}