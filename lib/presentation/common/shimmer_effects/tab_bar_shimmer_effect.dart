import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
import 'package:shimmer/shimmer.dart';

class TabBarShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            height: 40,
            margin: const EdgeInsets.only(top: 11),
            decoration: BoxDecoration(
              color: Colors.grey[300], // Placeholder color
              boxShadow: [
                BoxShadow(
                  color: Colors.grey[100]!, // Placeholder color
                  offset: const Offset(5, 0),
                  blurRadius: 5,
                  spreadRadius: 3,
                ),
              ],
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20.0),
                topLeft: Radius.circular(20.0),
              ),
            ),
          ),
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            height: 40,
            margin: const EdgeInsets.only(top: 17),
            decoration: BoxDecoration(
              color: Colors.grey[300], // Placeholder color
            ),
          ),
        ),
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10.0,
                  width: 10.0,
                  child: CustomPaint(painter: TrianglePainter()),
                ),
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey[100]!, // Placeholder color
                          offset: const Offset(0, 2),
                          blurRadius: 16,
                          spreadRadius: 1,
                        )
                      ],
                      color: Colors.grey[300], // Placeholder color
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(15),
                        bottomLeft: Radius.circular(15),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.0,
                  width: 10.0,
                  child: CustomPaint(
                    painter: UpsideDownTrianglePainter(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
