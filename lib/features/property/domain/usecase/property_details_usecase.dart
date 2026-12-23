import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/property/domain/entities/property_details.dart';
import 'package:agent_app/features/property/domain/repository/property_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';


class PropertyDetailsUseCase implements UseCase<Either<Failure, PropertyDetails>, int> {
  @override
  Future<Either<Failure, PropertyDetails>> call({int? param}) async {
    return sl<PropertyRepository>().getPropertyDetails(param!);
  }
}