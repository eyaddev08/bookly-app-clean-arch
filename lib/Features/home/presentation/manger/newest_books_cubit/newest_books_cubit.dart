import 'package:bloc/bloc.dart';
import 'package:bookly_app_clean_arch/Features/home/domain/use_case/fatch_newest_books_use_case.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/book_entity.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksState> {
  NewestBooksCubit(this.fetchNewestBooksUseCase) : super(NewestBooksInitial());

  final FetchNewestBooksUseCase fetchNewestBooksUseCase;

  Future<void> fetchNewestBooks({int pageNamber = 0}) async {
    if (pageNamber == 0) {
      emit(NewestBooksLoading());
    } else {
      emit(NewestBooksPaginationLoading());
    }

    var result = await fetchNewestBooksUseCase.call( pageNamber);

    result.fold((failure) {
      if (pageNamber == 0) {
        emit(NewestBooksFailure(failure.message));
      } else {
        emit(NewestBooksPaginationFailure(failure.message));
      }
    }, (books) {
      emit(NewestBooksSuccess(books));
    });
  }
}
