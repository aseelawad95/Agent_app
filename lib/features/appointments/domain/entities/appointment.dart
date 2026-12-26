import 'package:equatable/equatable.dart';

enum AppointmentStatus {
  pending(1, 'Pending'),
  confirmed(2, 'Confirmed'),
  cancelled(3, 'Cancelled'),   
  completed(4, 'Completed');   

  const AppointmentStatus(this.value, this.label);

  final int value;
  final String label;

  String get apiName => switch (this) {
        pending => 'Pending',
        confirmed => 'Confirmed',
        completed => 'Completed',
        cancelled => 'Cancelled',
      };

  static AppointmentStatus fromValue(int value) => values.firstWhere(
        (status) => status.value == value,
        orElse: () => throw FormatException('Unknown status: $value'),
      );

  List<AppointmentStatus> get nextStatuses => switch (this) {
        pending => [confirmed, cancelled],
        confirmed => [completed, cancelled],
        completed || cancelled => [],
      };
}

class AppointmentPropertyEntity extends Equatable {
  final int id;
  final String title;
  final double price;
  final List<String> images;

  const AppointmentPropertyEntity({
    required this.id,
    required this.title,
    required this.price,
    required this.images,
  });

  @override
  List<Object?> get props => [id, title, price, images];
}

class AppointmentCustomerEntity extends Equatable {
  final String id;
  final String fullName;
  final String phone;

  const AppointmentCustomerEntity({
    required this.id,
    required this.fullName,
    required this.phone,
  });

  @override
  List<Object?> get props => [id, fullName, phone];
}

class AppointmentEntity extends Equatable {
  final int id;
  final DateTime scheduledAt;
  final AppointmentStatus status;
  final String? notes;
  final AppointmentPropertyEntity property;
  final AppointmentCustomerEntity customer;

  const AppointmentEntity({
    required this.id,
    required this.scheduledAt,
    required this.status,
    this.notes,
    required this.property,
    required this.customer,
  });

  DateTime get date => scheduledAt;
  String get propertyTitle => property.title;
  double get price => property.price;
  String? get imageUrl => property.images.firstOrNull;
  String get customerName => customer.fullName;
  String get customerPhone => customer.phone;

  AppointmentEntity copyWith({AppointmentStatus? status}) => AppointmentEntity(
        id: id,
        scheduledAt: scheduledAt,
        status: status ?? this.status,
        notes: notes,
        property: property,
        customer: customer,
      );

  @override
  List<Object?> get props =>
      [id, scheduledAt, status, notes, property, customer];
}

typedef Appointment = AppointmentEntity;

extension AppointmentDateX on DateTime {
  static const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  String get _dayName => _days[weekday - 1];
  String get _fullDate => '$day ${_months[month - 1]} $year';

  String get headerLabel => '$_dayName, $_fullDate';

  String get cardLabel {
    final h = hour % 12 == 0 ? 12 : hour % 12;
    final m = minute.toString().padLeft(2, '0');
    return '$_dayName $_fullDate, $h:$m ${hour < 12 ? 'AM' : 'PM'}';
  }
}

extension PriceX on double {
  String get asJod {
    final formatted = round().toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (_) => ',',
        );
    return '$formatted JOD';
  }
}