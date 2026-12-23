import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/propertyType/domain/entities/property_type.dart';
import 'package:dartz/dartz.dart';


abstract class PropertyTypeRepository {
    Future<Either<Failure, List<PropertyType>>> getAllPropertyType();
}