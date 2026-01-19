import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_balipetpal/features/booking/domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  //call the parent attribute
  const BookingModel({
    required super.id,
    required super.petName,
    required super.scheduleTime,
    required super.serviceName,
    required super.status,
    required super.totalPrice,
  });

  // factory > convert firebase to json
  factory BookingModel.fromSnapshot(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return BookingModel(
      id: doc.id,
      petName: data["petName"] ??"No pet name",
      scheduleTime: (data['scheduledTime'] as Timestamp).toDate(),
      serviceName: data["serviceName"] ??"",
      status: data["status"]??"pending",
      totalPrice: (data['totalPrice'] as num).toDouble(),
    );
  }

  // re-convert form object to firebase

  Map<String,dynamic> toDocument(){
    return{
      "petName": petName,
      //convert the time
      "scheduleTime":Timestamp.fromDate(scheduleTime),
      "serviceName":serviceName,
      "status": status,
      "totalPrice":totalPrice
    };
  }
}
