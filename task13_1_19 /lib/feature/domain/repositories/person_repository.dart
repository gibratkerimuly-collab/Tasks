import 'package:dartz/dartz.dart';
import 'package:task13_1_19/core/error/failure.dart';
import 'package:task13_1_19/feature/domain/entities/person_entity.dart';

abstract class PersonRepository {
  Future<Either<Failure, List<PersonEntity>>> getAllPersons(int page);
  Future<Either<Failure, List<PersonEntity>>> searchPerson(String query);
}