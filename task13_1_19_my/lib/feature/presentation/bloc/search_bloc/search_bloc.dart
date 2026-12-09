import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task13_1_19_my/core/error/failure.dart';
import 'package:task13_1_19_my/feature/domain/usecases/search_person.dart';
import 'package:task13_1_19_my/feature/presentation/bloc/search_bloc/search_event.dart';
import 'package:task13_1_19_my/feature/presentation/bloc/search_bloc/search_state.dart';

const serverFailureMessage = 'Server Failure';
const cachedFailureMessage = 'Cache Failure';

class PersonSearchBloc extends Bloc<PersonSearchEvent, PersonSearchState> {
  final SearchPerson searchPerson;

  PersonSearchBloc({required this.searchPerson}) : super(PersonSearchEmpty()) {
    on<SearchPersons>((event, emit) async {
      emit(PersonSearchLoading());
      final result = await searchPerson(SearchPersonParams(query: event.personQuery));
      emit(result.fold(
        (failure) => PersonSearchError(message: _mapFailureToMessage(failure)),
        (persons) => PersonSearchLoaded(persons: persons),
      ));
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