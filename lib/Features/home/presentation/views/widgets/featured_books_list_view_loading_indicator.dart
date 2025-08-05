import 'package:bookly_app_clean_arch/Core/widgets/custom_fading_widget.dart';
import 'package:flutter/material.dart';

import 'custom_book_image_loading_indicator.dart';

class FeaturedBooksListViewLoadinIndicator extends StatelessWidget {
  const FeaturedBooksListViewLoadinIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFadingWidget(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * .3,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 15,
            itemBuilder: (context, index) {
              return const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: CustomBookImageLoadingIndicator(),
              );
            }),
      ),
    );
  }
}
