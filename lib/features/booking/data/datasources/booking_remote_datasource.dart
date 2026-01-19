import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_balipetpal/features/booking/data/models/booking_model.dart';

// this file meant to store class who will communicate with DB directly
// create abstract + function
abstract class BookingRemoteDataSource {
  Future<void> createBooking(BookingModel booking);
  Future<List<BookingModel>> getBookingHistory();
}

// create implementation
class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  // we're gonna need firestore here, the DB
  FirebaseFirestore firestore;
  BookingRemoteDataSourceImpl({required this.firestore});
  
  // override the functions
  @override
  Future<void> createBooking(BookingModel booking) async {
    // Mengakses collection 'bookings'
    // id dokumen bisa auto-generate, atau kita set sendiri jika ada id di model
    final bookingCollection = firestore.collection('bookings');

    // Jika ID kosong, biarkan firestore generate. Jika ada, pakai .doc(id).set()
    if (booking.id.isEmpty) {
      await bookingCollection.add(booking.toDocument());
    } else {
      await bookingCollection.doc(booking.id).set(booking.toDocument());
    }
  }

  @override
  Future<List<BookingModel>> getBookingHistory() async {
    final querySnapshot = await firestore.collection('bookings').get();

    return querySnapshot.docs
        .map((doc) => BookingModel.fromSnapshot(doc))
        .toList();
  }
}
