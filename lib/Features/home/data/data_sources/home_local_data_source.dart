import 'package:bookly_app_clean_arch/constants.dart';
import 'package:hive/hive.dart';

import '../../domain/entities/book_entity.dart';

abstract class HomeLocalDataSource {
  List<BookEntity> fetchFeatureBooks({int pageNamber = 0});
  List<BookEntity> fetchNewestBooks({int pageNamber = 0});
  List<BookEntity> fetchSimilarBooks({int pageNamber = 0, required String category});
}

class HomeLocalDataSourceImpl extends HomeLocalDataSource {
  @override
  List<BookEntity> fetchFeatureBooks({int pageNamber = 0}) {
    int startIndex = pageNamber * 10;
    int endIndex = (pageNamber + 1) * 10;

    var box = Hive.box<BookEntity>(kFeaturedBox);
    int length = box.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return box.values.toList().sublist(startIndex, endIndex);
  }

  @override
  List<BookEntity> fetchNewestBooks({int pageNamber = 0}) {
    int startIndex = pageNamber * 10;
    int endIndex = (pageNamber + 1) * 10;

    var box = Hive.box<BookEntity>(kNewestBox);
    int length = box.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return box.values.toList().sublist(startIndex, endIndex);
  }

  @override
  List<BookEntity> fetchSimilarBooks({int pageNamber = 0, required String category}) {
   int startIndex = pageNamber * 10;
    int endIndex = (pageNamber + 1) * 10;

    var box = Hive.box<BookEntity>(kSimilarBox);
    int length = box.values.length;
    if (startIndex >= length || endIndex > length) {
      return [];
    }
    return box.values.toList().sublist(startIndex, endIndex);
  }
}
