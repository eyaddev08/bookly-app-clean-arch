import 'package:bookly_app_clean_arch/Features/home/domain/entities/book_entity.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../Core/utils/app_router.dart';
import '../../../../../Core/utils/styles.dart';
import '../../../../../constants.dart';

import 'book_rating.dart';
import 'custom_book_image_loading_indicator.dart';
import 'custom_book_item.dart';

class BookListViewItem extends StatelessWidget {
  const BookListViewItem({super.key, required this.books});
  // final String image;
  // final String title;
  // final String authorName;
  // final num rating;
  // final int count;

  final BookEntity books;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRouter.kBookDetailsView, extra: books);
      },
      child: SizedBox(
        height: 125,
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 2.5 / 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CustomBookImage(
                  image: books.image ?? '',
                ),
              ),
            //  CachedNetworkImage(
            //       imageUrl: books.image ?? '',
            //       fit: BoxFit.fill,
            //       placeholder: (context, url) =>
            //           const CustomBookImageLoadingIndicator(),
            //       errorWidget: (context, url, error) =>
            //           const CustomBookImageLoadingIndicator(),
            //     ),
            ),
            const SizedBox(
              width: 30,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .5,
                    child: Text(
                      // 'Harry Potter and the Goblet of Fire',
                      books.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Styles.textStyle20.copyWith(
                        fontFamily: kGtSectraFine,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    // 'J.K. Rowling',
                    books.authorName ?? '',
                    style: Styles.textStyle14,
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Row(
                    children: [
                      Text(
                        'Free',
                        // books.price as String,
                        style: Styles.textStyle20.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      BookRating(
                        rating: books.rating ?? 0.0,
                        count: books.count ?? 0,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
