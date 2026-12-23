import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/propertyType/domain/entities/property_type.dart';
import 'package:agent_app/features/propertyType/domain/repository/property_type_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';



class PropertyTypeUseCase implements UseCase<Either<Failure, List<PropertyType>>, void> {
  @override
  Future<Either<Failure, List<PropertyType>>> call({void param}) async {
    return sl<PropertyTypeRepository>().getAllPropertyType();
  }
}