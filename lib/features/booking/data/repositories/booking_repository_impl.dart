// implement the repository from domain layer
// we have to try-catch the errors possibly happend here
import 'package:dartz/dartz.dart';
import 'package:flutter_balipetpal/core/error/failures.dart';
import 'package:flutter_balipetpal/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:flutter_balipetpal/features/booking/data/models/booking_model.dart';
import 'package:flutter_balipetpal/features/booking/domain/entities/booking_entity.dart';
import 'package:flutter_balipetpal/features/booking/domain/repositories/booking_repository.dart';

class BookingRepositoryImpl implements BookingRepository {
  // we need data to check here
  final BookingRemoteDataSource remoteDataSource;
  const BookingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failures, List<BookingEntity>>> getBookingHistory(
    String userId,
  ) async {
    try {
      final result = await remoteDataSource.getBookingHistory();
      return Right(result);
    } catch (e) {
      throw Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failures, BookingEntity>> createBooking(BookingEntity booking) async {
    try {
      final bookingModel = BookingModel(
        id: booking.id,
        petName: booking.petName,
        scheduleTime: booking.scheduleTime,
        serviceName: booking.serviceName,
        status: booking.status,
        totalPrice: booking.totalPrice,
      );
  await remoteDataSource.createBooking(bookingModel);
      return Right(booking);
    } catch (e) {
      throw Left(ServerFailure(e.toString()));
    }
  }
}
