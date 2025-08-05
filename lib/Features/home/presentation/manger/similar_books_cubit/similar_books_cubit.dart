import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/book_entity.dart';
import '../../../domain/use_case/fatch_similar_books_use_case.dart';

part 'similar_books_state.dart';

class SimilarBooksCubit extends Cubit<SimilarBooksState> {
  SimilarBooksCubit(this.fetchSimilarBooksUseCase)
      : super(SimilarBooksInitial());

  final FetchSimilarBooksUseCase fetchSimilarBooksUseCase;

  Future<void> fetchSimilarBooks(
      {int pageNamber = 0, required String category}) async {
    if (pageNamber == 0 ) {
      emit(SimilarBooksLoading());
    } else {
      emit(SimilarBooksPaginationLoading());
    }

    var result = await fetchSimilarBooksUseCase.call(pageNamber, category);

    result.fold((failure) {
      if (pageNamber == 0) {
        emit(SimilarBooksFailure(failure.message));
      } else {
        emit(SimilarBooksPaginationFailure(failure.message));
      }
    }, (books) {
      emit(SimilarBooksSuccess(books));
    });
  }
}
