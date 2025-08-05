import 'package:bookly_app_clean_arch/Core/utils/simple_bloc_observer.dart';
import 'package:bookly_app_clean_arch/Features/home/data/repos/home_repo_impl.dart';
import 'package:bookly_app_clean_arch/Features/home/domain/entities/book_entity.dart';
import 'package:bookly_app_clean_arch/Features/home/domain/use_case/fatch_featured_books_use_case.dart';
import 'package:bookly_app_clean_arch/Features/home/domain/use_case/fatch_newest_books_use_case.dart';
import 'package:bookly_app_clean_arch/Features/home/presentation/manger/feature_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app_clean_arch/Features/home/presentation/manger/newest_books_cubit/newest_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';

import 'Core/utils/app_router.dart';
import 'Core/utils/functions/setup_service_locator.dart';
import 'constants.dart';

void main() async {
  await Hive.initFlutter();
  Hive.registerAdapter(BookEntityAdapter());
  setupServiceLocator();
  await Hive.openBox<BookEntity>(kFeaturedBox);
  await Hive.openBox<BookEntity>(kNewestBox);
  await Hive.openBox<BookEntity>(kSimilarBox);
  Bloc.observer = SimpleBlocObserver();

  runApp(const Bookly());
}

class Bookly extends StatelessWidget {
  const Bookly({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) {
            return FeaturedBooksCubit(
              FetchFeaturedBooksUseCase(
                getIt.get<HomeRepoEmpl>(),
              ),
            )..fetchFeaturedBooks();
          }),
          BlocProvider(create: (context) {
            return NewestBooksCubit(
              FetchNewestBooksUseCase(
                getIt.get<HomeRepoEmpl>(),
              ),
            )..fetchNewestBooks();
          }),
        ],
        child: MaterialApp.router(
          routerConfig: AppRouter.router,
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: kPrimaryColor,
            textTheme:
                GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
          ),
        ));
  }
}
