import 'package:dartz/dartz.dart';
import 'package:flutter_balipetpal/core/error/failures.dart';
import 'package:flutter_balipetpal/core/usecases/usecase.dart';
import 'package:flutter_balipetpal/features/booking/domain/entities/booking_entity.dart';
import 'package:flutter_balipetpal/features/booking/domain/repositories/booking_repository.dart';

class CreateBookingUsecase implements UseCase<BookingEntity, BookingEntity> {
  final BookingRepository bookingRepository;

  CreateBookingUsecase(this.bookingRepository);

  @override
  Future<Either<Failures, BookingEntity>> call(BookingEntity params) async {
    // Di sini bisa ditambahkan validasi bisnis logic
    // Contoh: Cek apakah tanggal booking tidak boleh di masa lalu
    if (params.scheduleTime.isBefore(DateTime.now())) {
        return const Left(ServerFailure("Cannot book for past dates"));
    }
    
    return await bookingRepository.createBooking(params);
  }
}
