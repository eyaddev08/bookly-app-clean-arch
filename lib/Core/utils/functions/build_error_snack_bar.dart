import 'package:bookly_app_clean_arch/constants.dart';
import 'package:flutter/material.dart';


SnackBar buildErrorSnackBar(String message) {
  return SnackBar(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
      side: const BorderSide(color: kPrimaryColor)
    ),
    backgroundColor: Colors.red,
    content: Text(
      message,
      style: const TextStyle(color: Colors.white),
    ),
    duration: const Duration(seconds: 3),
  );
}
