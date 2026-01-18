import 'package:equatable/equatable.dart';

class BookingEntity extends Equatable{
  final String id;
  final String petName;
  final String serviceName;
  final DateTime scheduleTime ;
  final double totalPrice ;
  final String status;

const BookingEntity({
  required this.id,
  required this.petName,
  required this.serviceName,
  required this.scheduleTime,
  required this.totalPrice,
  required this.status
});

@override
  List<Object?> get props => [id, petName, serviceName, scheduleTime, status];
}