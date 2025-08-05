import 'package:bookly_app_clean_arch/Core/errors/failure.dart';
import 'package:bookly_app_clean_arch/Core/use_case/use_case.dart';
import 'package:dartz/dartz.dart';

import '../entities/book_entity.dart';
import '../repo/home_repo.dart';

class FetchNewestBooksUseCase extends UseCase<List<BookEntity>, int, NoParameter> {
  final HomeRepo homeRepo;

  FetchNewestBooksUseCase(this.homeRepo);
  @override
  Future<Either<Failure, List<BookEntity>>> call([int parameter = 0, NoParameter? category]) async {
    return await homeRepo.fetchNewestBooks(pageNamber: parameter );
  }
}