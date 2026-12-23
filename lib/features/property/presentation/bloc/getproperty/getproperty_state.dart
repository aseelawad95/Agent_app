part of 'getproperty_cubit.dart';

abstract class GetPropertyState extends Equatable {
  const GetPropertyState();

  @override
  List<Object?> get props => [];
}

class GetpropertyInitial extends GetPropertyState {}


class GetpropertyLoading extends GetPropertyState {}

class GetpropertyLoaded extends GetPropertyState {
  final List<Property> property;

  const GetpropertyLoaded(this.property);

  @override
  List<Object?> get props => [property];
}

class GetpropertyError extends GetPropertyState {
  final String message;

  const GetpropertyError(this.message);

  @override
  List<Object?> get props => [message];
}