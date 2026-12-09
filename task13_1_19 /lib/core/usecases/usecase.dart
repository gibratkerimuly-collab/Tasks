import 'package:dartz/dartz.dart';
import 'package:task13_1_19/core/error/failure.dart';

abstract class UseCase<Result, Params> {
  Future<Either<Failure, Result>> call(Params params);
}