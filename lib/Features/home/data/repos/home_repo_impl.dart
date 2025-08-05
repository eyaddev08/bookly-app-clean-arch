import 'package:bookly_app_clean_arch/Core/errors/failure.dart';
import 'package:bookly_app_clean_arch/Features/home/data/data_sources/home_local_data_source.dart';
import 'package:bookly_app_clean_arch/Features/home/data/data_sources/home_remote_data_source.dart';
import 'package:bookly_app_clean_arch/Features/home/domain/entities/book_entity.dart';
import 'package:bookly_app_clean_arch/Features/home/domain/repo/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoEmpl extends HomeRepo {
  final HomeLocalDataSource homeLocalDataSource;
  final HomeRemoteDataSource homeRemoteDataSource;

  HomeRepoEmpl(
      {required this.homeLocalDataSource, required this.homeRemoteDataSource});
  @override
  Future<Either<Failure, List<BookEntity>>> fetchFeatureBooks({int pageNamber = 0}) async {
    try {
      List<BookEntity> books;
      books = homeLocalDataSource.fetchFeatureBooks(pageNamber: pageNamber);
      if (books.isNotEmpty) {
        return right(books);
      }
      books = await homeRemoteDataSource.fetchFeatureBooks(pageNamber: pageNamber);
      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromExceptionError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BookEntity>>> fetchNewestBooks({int pageNamber = 0}) async {
    try {
      List<BookEntity> books;
      books = homeLocalDataSource.fetchNewestBooks(pageNamber: pageNamber);
      if (books.isNotEmpty) {
        return right(books);
      }
      books = await homeRemoteDataSource.fetchNewestBooks(pageNamber: pageNamber);
      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromExceptionError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
  
  @override
  Future<Either<Failure, List<BookEntity>>> fetchSimilarBooks({int pageNamber = 0, required String category}) async{
     try {
      List<BookEntity> books;
      books = homeLocalDataSource.fetchSimilarBooks(pageNamber: pageNamber, category: category);
      if (books.isNotEmpty) {
        return right(books);
      }
      books = await homeRemoteDataSource.fetchSimilarBooks(pageNamber: pageNamber, category: category);
      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromExceptionError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
