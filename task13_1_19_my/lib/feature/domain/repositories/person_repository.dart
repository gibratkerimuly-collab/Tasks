import 'package:dartz/dartz.dart';
import 'package:task13_1_19_my/core/error/failure.dart';
import 'package:task13_1_19_my/feature/domain/entities/person_entity.dart';

abstract class PersonRepository {
  Future<Either<Failure, List<PersonEntity>>> getAllPersons(int page);
  Future<Either<Failure, List<PersonEntity>>> searchPerson(String query);
}