import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task13_1_19_my/core/error/failure.dart';
import 'package:task13_1_19_my/feature/domain/entities/person_entity.dart';
import 'package:task13_1_19_my/feature/domain/usecases/get_all_persons.dart';
import 'package:task13_1_19_my/feature/presentation/bloc/person_list_cubit/person_list_state.dart';

const serverFailureMessage = 'Server Failure';
const cachedFailureMessage = 'Cache Failure';

class PersonListCubit extends Cubit<PersonState> {
  final GetAllPersons getAllPersons;

  PersonListCubit({required this.getAllPersons}) : super(PersonEmpty());

  int page = 1;

  void loadPerson() async {
    if (state is PersonLoading) return;

    final currentState = state;

    var oldPerson = <PersonEntity>[];
    if (currentState is PersonLoaded) {
      oldPerson = currentState.personsList;
    }

    emit(PersonLoading(oldPerson, isFirstFetch: page == 1));

    final failureOrPerson = await getAllPersons(PagePersonParams(page: page));

    failureOrPerson.fold((error) => emit(PersonError(message: _mapFailureToMessage(error))), (character) {
      page++;
      final persons = [
        ...(state as PersonLoading).oldPersonsList,
        ...character,
      ];
      emit(PersonLoaded(persons));
    });
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) {
      return serverFailureMessage;
    } else if (failure is CacheFailure) {
      return cachedFailureMessage;
    } else {
      return 'Unexpected Error';
    }
  }

}