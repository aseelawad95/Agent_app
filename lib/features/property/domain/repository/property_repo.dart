import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/property/domain/entities/create_property.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/domain/entities/property_details.dart';
import 'package:agent_app/features/property/domain/entities/property_filter.dart';
import 'package:dartz/dartz.dart';


abstract class PropertyRepository {
    Future<Either<Failure, List<Property>>> getAllProperties({PropertyFilterParams? filter,});
    Future<Either<Failure, Property>> createProperty(CreatePropertyParams property);
    Future<Either<Failure, PropertyDetails>> getPropertyDetails(int id);
}