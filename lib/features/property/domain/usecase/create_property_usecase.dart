import 'package:agent_app/core/errors/server_failure.dart';
import 'package:agent_app/core/usecase/usecase.dart';
import 'package:agent_app/features/property/domain/entities/create_property.dart';
import 'package:agent_app/features/property/domain/entities/property.dart';
import 'package:agent_app/features/property/domain/repository/property_repo.dart';
import 'package:agent_app/service_locator.dart';
import 'package:dartz/dartz.dart';



class CreatePropertyUseCase implements UseCase<Either<Failure, Property>, CreatePropertyParams> {
  @override
  Future<Either<Failure, Property>> call({CreatePropertyParams? param}) async {
    return sl<PropertyRepository>().createProperty(param!);
  }
}