// import 'package:bookly_app_clean_arch/Core/utils/api_service.dart';

import 'package:bookly_app_clean_arch/constants.dart';

import '../../../../Core/utils/api_service.dart';
import '../../../../Core/utils/functions/save_books.dart';
import '../../domain/entities/book_entity.dart';
import '../models/book_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<BookEntity>> fetchFeatureBooks({int pageNamber = 0});
  Future<List<BookEntity>> fetchNewestBooks({int pageNamber = 0});
  Future<List<BookEntity>> fetchSimilarBooks(
      {int pageNamber = 0, required String category});
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource {
  final ApiService apiService;
  HomeRemoteDataSourceImpl(this.apiService);
  @override
  Future<List<BookEntity>> fetchFeatureBooks({int pageNamber = 0}) async {
    var data = await apiService.get(
        endPoint:
            'volumes?Filtering=free-ebooks&q=supject:Programming&startIndex=${pageNamber * 10}');
    List<BookEntity> books = getBooksList(data);
    saveBooksData(books, kFeaturedBox);
    return books;
  }

  @override
  Future<List<BookEntity>> fetchNewestBooks({int pageNamber = 0}) async {
    var data = await apiService.get(
        endPoint:
            'volumes?Filtering=free-ebooks&Sorting=newest&q=Programming&startIndex=${pageNamber * 10}');
    List<BookEntity> books = getBooksList(data);
    saveBooksData(books, kNewestBox);
    // https://www.googleapis.com/books/v1/volumes?Filtering=free-ebooks&startIndex=20&Sorting=newest&q=Programming
    return books;
  }

  @override
  Future<List<BookEntity>> fetchSimilarBooks(
      {int pageNamber = 0, required String category}) async {
    var data = await apiService.get(
        endPoint:
            'volumes?Filtering=free-ebooks&Sorting=relevance &q=supject:Programming&startIndex=${pageNamber * 20}');
    List<BookEntity> books = getBooksList(data);
    saveBooksData(books, kSimilarBox);
    return books;
  }
}

List<BookEntity> getBooksList(Map<String, dynamic> data) {
  List<BookEntity> books = [];
  for (var bookMap in data['items']) {
    books.add(BookModel.fromJson(bookMap));
  }
  return books;
}

// // List<BookEntity> books = [];
// // for (var bookMap in data['items']) {
// // books.add(BookModel.fromJson(bookMap));
// // }