// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../../../../Core/utils/functions/build_error_snack_bar.dart';
// import '../../../domain/entities/book_entity.dart';
// import '../../manger/newest_books_cubit/newest_books_cubit.dart';
// import '../../manger/similar_books_cubit/similar_books_cubit.dart';
// import 'best_seller_list_view.dart';
// import 'similar_books_list_view.dart';

// class SimilarBooksListViewBlocConsumer extends StatefulWidget {
//   const SimilarBooksListViewBlocConsumer({
//     super.key,
//   });

//   @override
//   State<SimilarBooksListViewBlocConsumer> createState() =>
//       _SimilarBooksListViewBlocConsumerState();
// }

// class _SimilarBooksListViewBlocConsumerState
//     extends State<SimilarBooksListViewBlocConsumer> {
//   List<BookEntity> books = [];

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SimilarBooksCubit,SimilarBooksState>(
                         
//       builder: (context, state) {
//         if (state is SimilarBooksSuccess) {
//           return SimilarBooksListview(books: books);
//         } else if (state is SimilarBooksFailure) {
//           return Center(child: Text(state.errMessage));
//         } else {
//           return const Center(child: CircularProgressIndicator());
//         }
//       },
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../Core/utils/functions/build_error_snack_bar.dart';
import '../../../domain/entities/book_entity.dart';
import '../../manger/newest_books_cubit/newest_books_cubit.dart';
import '../../manger/similar_books_cubit/similar_books_cubit.dart';
import 'best_seller_list_view.dart';
import 'similar_books_list_view.dart';

class SimilarBooksListViewBlocConsumer extends StatefulWidget {
  const SimilarBooksListViewBlocConsumer({
    super.key,
  });

  @override
  State<SimilarBooksListViewBlocConsumer> createState() =>
      _SimilarBooksListViewBlocConsumerState();
}

class _SimilarBooksListViewBlocConsumerState
    extends State<SimilarBooksListViewBlocConsumer> {
  List<BookEntity> books = [];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SimilarBooksCubit,SimilarBooksState>(
      listener: (context, state) {
        if (state is SimilarBooksSuccess) {
          books.addAll(state.books);
        }

        if (state is SimilarBooksPaginationFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            buildErrorSnackBar(state.errMessage),
          );
        }
      },                   
      builder: (context, state) {
        if (state is SimilarBooksSuccess ||
            state is SimilarBooksPaginationLoading ||
            state is SimilarBooksPaginationFailure) {
          return SimilarBooksListview(books: books);
        } else if (state is SimilarBooksFailure) {
          return Center(child: Text(state.errMessage));
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
