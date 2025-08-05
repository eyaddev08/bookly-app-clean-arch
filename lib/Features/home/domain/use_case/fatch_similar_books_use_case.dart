import 'package:dartz/dartz.dart';

import '../../../../Core/errors/failure.dart';
import '../../../../Core/use_case/use_case.dart';
import '../entities/book_entity.dart';
import '../repo/home_repo.dart';

class FetchSimilarBooksUseCase extends UseCase<List<BookEntity>, int , String> {
  final HomeRepo homeRepo;

  FetchSimilarBooksUseCase(this.homeRepo);
  @override
  Future<Either<Failure, List<BookEntity>>> call([int parameter = 0, String? category]) async {
    return await homeRepo.fetchSimilarBooks(pageNamber: parameter, category: category!);
  }
}
