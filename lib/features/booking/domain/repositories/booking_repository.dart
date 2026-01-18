import 'package:dartz/dartz.dart';
import 'package:flutter_balipetpal/core/error/failures.dart';
import 'package:flutter_balipetpal/features/booking/domain/entities/booking_entity.dart';

// ini akan digunakan sebagai cetak biru untuk Menjembatani domain dengan data tanpa membuat domain tahu soal database / API.
abstract class BookingRepository {
  // ambil history
  Future<Either<Failures, List<BookingEntity>>> getBookingHistory(
    String userId,
  ); ///[userId] merupakan data yang diperlukan. [getBookingHistory()] merupakan cetak biru yang akan digunakan pada usecase nanti [CreateBookingUsecase]
  // crate new booking
  Future<Either<Failures, BookingEntity>> createBooking(BookingEntity booking);
}
