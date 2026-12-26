import 'package:agent_app/features/appointments/domain/entities/appointment.dart';

class AppointmentModel {
  final int id;
  final DateTime scheduledAt;
  final int status;
  final String? notes;
  final Map<String, dynamic> property;
  final Map<String, dynamic> customer;

  AppointmentModel({
    required this.id,
    required this.scheduledAt,
    required this.status,
    this.notes,
    required this.property,
    required this.customer,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'] as int,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      status: json['status'] as int,
      notes: json['notes'] as String?,
      property: json['property'] as Map<String, dynamic>,
      customer: json['customer'] as Map<String, dynamic>,
    );
  }

  AppointmentEntity toEntity() {
    return AppointmentEntity(
      id: id,
      scheduledAt: scheduledAt,
      status: AppointmentStatus.fromValue(status),
      notes: notes,
      property: AppointmentPropertyEntity(
        id: property['id'] as int,
        title: property['title'] as String? ?? '',
        price: (property['price'] as num).toDouble(),
        images: List<String>.from(property['images'] as List? ?? []),
      ),
      customer: AppointmentCustomerEntity(
        id: customer['id'] as String,
        fullName: customer['fullName'] as String? ?? '',
        phone: customer['phone'] as String? ?? '',
      ),
    );
  }
}