import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MutualFundListSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.separated(
        itemCount: 10,
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                        flex: 7,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                width: double.infinity,
                                height: 20,
                                decoration: BoxDecoration(
                                    color: Colors.white, borderRadius: BorderRadius.circular(4))),
                            SizedBox(height: 4),
                            Container(
                                width: 100,
                                height: 20,
                                decoration: BoxDecoration(
                                    color: Colors.white, borderRadius: BorderRadius.circular(4))),
                          ],
                        )),
                    SizedBox(width: 5),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                              width: double.infinity,
                              height: 20,
                              decoration:
                                  BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4))),
                          const SizedBox(height: 5),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(width: 50, height: 17, color: Colors.white),
                              Container(
                                  height: 17,
                                  width: 17,
                                  padding: const EdgeInsets.all(2),
                                  margin: const EdgeInsets.only(left: 2),
                                  decoration: BoxDecoration(
                                      color: Colors.white, borderRadius: BorderRadius.circular(5))),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: Colors.white, thickness: 1),
          );
        },
      ),
    );
  }
}
