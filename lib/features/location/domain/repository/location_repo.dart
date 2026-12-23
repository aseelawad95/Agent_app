import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/features/property/domain/entities/location.dart';
import 'package:dartz/dartz.dart';


abstract class LocationRepository {
    Future<Either<Failure, List<Location>>> getAllLocations();
}