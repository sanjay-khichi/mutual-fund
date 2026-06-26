import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class OrderDetailSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                ShimmerRow(children: [
                  Expanded(
                    flex: 9,
                    child: Container(
                        height: 30,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                  ),
                  SizedBox(width: 10),
                  Expanded(flex: 1, child: ShimmerBox(width: double.infinity, height: 50))
                ]),
                const SizedBox(height: 15),
                ShimmerRow(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                  ],
                ),
                const SizedBox(height: 5),
                ShimmerRow(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ShimmerText(fontWeight: FontWeight.w800),
                    ShimmerText(fontWeight: FontWeight.w800),
                  ],
                ),
                const SizedBox(height: 5),
                ShimmerDivider(),
                const SizedBox(height: 5),
                const SizedBox(height: 12),
                ShimmerRow(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                  ],
                ),
                const SizedBox(height: 12),
                ShimmerRow(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                  ],
                ),
                const SizedBox(height: 12),
                ShimmerRow(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                  ],
                ),
                const SizedBox(height: 12),
                ShimmerRow(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                        height: 17,
                        width: 100,
                        padding: const EdgeInsets.all(2),
                        margin: const EdgeInsets.only(left: 2),
                        decoration:
                            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                    Row(
                      children: [
                        Container(
                            height: 17,
                            width: 100,
                            padding: const EdgeInsets.all(2),
                            margin: const EdgeInsets.only(left: 2),
                            decoration:
                                BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5))),
                        SizedBox(width: 3),
                        ShimmerIcon(),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 20),
              child: ShimmerText(maxLines: 1, fontWeight: FontWeight.w800, fontSize: 16)),
          ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return StepperSkeleton();
            },
            separatorBuilder: (BuildContext context, int index) {
              return Align(
                alignment: Alignment.topLeft,
                child: Container(
                  margin: const EdgeInsets.only(left: 50),
                  color: Colors.grey[300],
                  height: 20,
                  width: 2,
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            child: ShimmerText(),
          ),
          Align(
            alignment: Alignment.center,
            child: Row(
              children: [
                ShimmerText(),
                ShimmerText(),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class ShimmerRow extends StatelessWidget {
  final MainAxisAlignment mainAxisAlignment;
  final List<Widget> children;

  const ShimmerRow({this.mainAxisAlignment = MainAxisAlignment.start, required this.children});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        mainAxisAlignment: mainAxisAlignment,
        children: children,
      ),
    );
  }
}

class ShimmerText extends StatelessWidget {
  final double? fontSize;
  final FontWeight? fontWeight;
  final int maxLines;

  const ShimmerText({this.fontSize, this.fontWeight, this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Text(
        '',
        style: TextStyle(fontSize: fontSize, fontWeight: fontWeight),
        maxLines: maxLines,
      ),
    );
  }
}

class ShimmerBox extends StatelessWidget {
  final double width;
  final double height;

  const ShimmerBox({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        color: Colors.white,
      ),
    );
  }
}

class ShimmerDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Divider(
        color: Colors.white,
        thickness: 1,
      ),
    );
  }
}

class ShimmerIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Icon(Icons.copy, color: Colors.white),
    );
  }
}

class StepperSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white, // Adjust the color as needed
            ),
            child: Row(
              children: [
                Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.grey[300]!, // Adjust the color as needed
                      width: 5,
                    ),
                    color: Colors.grey[300]!, // Adjust the color as needed
                  ),
                  child: const SizedBox.shrink(),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 100, // Adjust the width as needed
                      height: 16, // Adjust the height as needed
                      color: Colors.grey[300]!, // Adjust the color as needed
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: 80, // Adjust the width as needed
                      height: 16, // Adjust the height as needed
                      color: Colors.grey[300]!, // Adjust the color as needed
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
