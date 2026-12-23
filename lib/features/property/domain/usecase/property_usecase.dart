import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/domain/entities/property_filter.dart';
import 'package:agent_app/features/property/domain/repository/property_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';



class PropertyUseCase
    implements UseCase<Either<Failure, List<Property>>, PropertyFilterParams?> {
  @override
  Future<Either<Failure, List<Property>>> call({
    PropertyFilterParams? param,
  }) async {
    return sl<PropertyRepository>().getAllProperties(filter: param);
  }
}