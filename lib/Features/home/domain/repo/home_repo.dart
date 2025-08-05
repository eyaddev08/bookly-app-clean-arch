import 'package:bookly_app_clean_arch/Core/errors/failure.dart';
import 'package:dartz/dartz.dart';

import '../entities/book_entity.dart';

abstract class HomeRepo {
  Future<Either<Failure,List<BookEntity>>> fetchFeatureBooks({int pageNamber = 0});
  Future<Either<Failure,List<BookEntity>>> fetchNewestBooks({int pageNamber = 0});
    Future<Either<Failure,List<BookEntity>>> fetchSimilarBooks({int pageNamber = 0 ,required String category});

}
