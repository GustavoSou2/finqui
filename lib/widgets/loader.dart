import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

Widget buildLoader() {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Column(
      children: List.generate(
        6,
        (index) => Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          height: 80,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    ),
  );
}
