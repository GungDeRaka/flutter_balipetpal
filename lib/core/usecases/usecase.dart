// Interface generik untuk semua UseCase. Menggunakan Either dari package dartz untuk memastikan return value selalu berupa Gagal (Left) atau Sukses (Right).

import 'package:dartz/dartz.dart';
import 'package:flutter_balipetpal/core/error/failures.dart';

// Type: Tipe data kembalian sukses (misal: BookingEntity)
// Params: Parameter yang dibutuhkan (misal: BookingID)
abstract class UseCase<Type, Params>{
  Future<Either<Failures, Type>> call(Params params);
}

class NoParam{}