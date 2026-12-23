import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/location/domain/repository/location_repo.dart';
import 'package:agent_app/features/property/domain/entities/location.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';




class LocationUseCase implements UseCase<Either<Failure, List<Location>>, void> {
  @override
  Future<Either<Failure, List<Location>>> call({void param}) async {
    return sl<LocationRepository>().getAllLocations();
  }
}