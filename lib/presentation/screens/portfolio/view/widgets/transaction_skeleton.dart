import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/common_dot.dart';
import 'package:shimmer/shimmer.dart';

class TransactionSkeleton extends StatelessWidget {
  final int? length;

  const TransactionSkeleton({super.key, this.length});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      itemCount: length ?? 20,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 100,
                  height: 25,
                  margin: const EdgeInsets.only(bottom: 8, top: 5),
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                  decoration: BoxDecoration(
                    color: lightGreenBorder.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 100,
                      height: 12,
                      margin: const EdgeInsets.only(bottom: 8, top: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                      decoration: BoxDecoration(
                        color: lightGreenBorder.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    Container(
                      width: 100,
                      height: 12,
                      margin: const EdgeInsets.only(bottom: 8, top: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                      decoration: BoxDecoration(
                        color: lightGreenBorder.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 90,
                      height: 10,
                      margin: const EdgeInsets.only(bottom: 8, top: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                      decoration: BoxDecoration(
                        color: lightGreenBorder.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    Container(
                      width: 90,
                      height: 10,
                      margin: const EdgeInsets.only(bottom: 8, top: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                      decoration: BoxDecoration(
                        color: lightGreenBorder.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Dot(),
                    const SizedBox(width: 3),
                    Container(
                      width: 90,
                      height: 10,
                      margin: const EdgeInsets.only(bottom: 8, top: 5),
                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
                      decoration: BoxDecoration(
                        color: lightGreenBorder.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Divider(color: lightPrimaryDividerColor),
              ],
            ),
          ),
        );
      },
    );
  }
}
