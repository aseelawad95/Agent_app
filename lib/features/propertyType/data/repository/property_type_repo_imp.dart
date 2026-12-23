import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/propertyType/data/source/property_type_apiservice.dart';
import 'package:agent_app/features/propertyType/domain/entities/property_type.dart';
import 'package:agent_app/features/propertyType/domain/repository/property_type_repo.dart';
import 'package:dartz/dartz.dart';




class  PropertyTypeRepositoryImpl extends  PropertyTypeRepository {
   final  PropertyTypeApiService propertyTypeApiService;
    PropertyTypeRepositoryImpl(this.propertyTypeApiService);

  @override
  Future<Either<Failure, List<PropertyType>>> getAllPropertyType() async {
     final result = await propertyTypeApiService.getAllPropertyType();
  
   return result.fold(
      (failure) => Left(failure),
      (propertTypeModels) {
        final propertyType = propertTypeModels.map((model) => model.toEntity()).toList();
        return Right(propertyType); 
      },
    );
  }


}
