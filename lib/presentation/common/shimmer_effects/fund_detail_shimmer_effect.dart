import 'package:flutter/material.dart';
import 'package:mf_flutter/assets.dart';

var _shimmerGradient = LinearGradient(
    colors: [Colors.grey[300]!, Colors.grey[100]!],
    stops: [0.1, 0.4],
    begin: Alignment(-1.0, -0.3),
    end: Alignment(1.0, 0.3),
    tileMode: TileMode.clamp);

class ShimmerFundDetail extends StatefulWidget {
  const ShimmerFundDetail({super.key});

  @override
  State<ShimmerFundDetail> createState() => _ShimmerFundDetailState();
}

class _ShimmerFundDetailState extends State<ShimmerFundDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Shimmer(
        linearGradient: _shimmerGradient,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          physics: const NeverScrollableScrollPhysics(),
          children: [
            Row(children: [
              CustomShimmerLoading(width: 40, height: 20),
              Spacer(),
              CustomShimmerLoading(width: 20, height: 20)
            ]),
            SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomShimmerLoading(width: double.infinity, height: 20),
                    SizedBox(height: 3),
                    CustomShimmerLoading(width: 100, height: 15),
                  ],
                ),
              ),
              SizedBox(width: 10),
              CustomShimmerLoading(width: 40, height: 40)
            ]),
            SizedBox(height: 12),
            Row(children: [
              CustomShimmerLoading(width: 80, height: 20),
              SizedBox(width: 10),
              CustomShimmerLoading(width: 5, height: 5),
              SizedBox(width: 10),
              CustomShimmerLoading(width: 80, height: 20),
              SizedBox(width: 10),
              CustomShimmerLoading(width: 5, height: 5),
              SizedBox(width: 10),
              CustomShimmerLoading(width: 80, height: 20),
              SizedBox(width: 10),
              CustomShimmerLoading(width: 5, height: 5),
            ]),
            SizedBox(height: 20),
            AspectRatio(aspectRatio: 16 / 10, child: CustomShimmerLoading(width: 10, height: 10)),
            SizedBox(height: 20),
            CustomShimmerLoading(width: double.infinity, height: 40),
            SizedBox(height: 10),
            Row(children: [
              CustomShimmerLoading(width: 100, height: 20),
              Spacer(),
              CustomShimmerLoading(width: 20, height: 20)
            ]),
            SizedBox(height: 10),
            Row(children: [
              commonShimmerColumn(height: 20, width: 100),
              Spacer(),
              commonShimmerColumn(height: 20, width: 100),
            ]),
            SizedBox(height: 10),
            CustomShimmerLoading(width: double.infinity, height: 2),
            SizedBox(height: 10),
            SizedBox(height: 10),
            Row(children: [
              commonShimmerColumn(height: 20, width: 100),
              Spacer(),
              commonShimmerColumn(height: 20, width: 100),
            ]),
            SizedBox(height: 10),
            CustomShimmerLoading(width: double.infinity, height: 2),
            SizedBox(height: 10),
            Row(children: [
              commonShimmerColumn(height: 20, width: 100),
              Spacer(),
              commonShimmerColumn(height: 20, width: 100),
            ]),
            SizedBox(height: 10),
            CustomShimmerLoading(width: double.infinity, height: 2),
            SizedBox(height: 10),
            Row(children: [
              commonShimmerColumn(height: 20, width: 100),
              Spacer(),
              commonShimmerColumn(height: 20, width: 100),
            ]),
            SizedBox(height: 10),
            CustomShimmerLoading(width: double.infinity, height: 2),
            SizedBox(height: 10),
            Row(children: [
              commonShimmerColumn(height: 20, width: 100),
              Spacer(),
              commonShimmerColumn(width: 100, height: 20),
            ]),
            SizedBox(height: 10),
            CustomShimmerLoading(width: double.infinity, height: 2),
          ],
        ),
      ),
    ));
  }

  Widget commonShimmerColumn({required double width, required double height}) {
    return Column(
      children: [
        CustomShimmerLoading(width: width, height: height),
        SizedBox(height: 10),
        CustomShimmerLoading(width: width, height: height),
      ],
    );
  }
}

class Shimmer extends StatefulWidget {
  static ShimmerState? of(BuildContext context) {
    return context.findAncestorStateOfType<ShimmerState>();
  }

  const Shimmer({super.key, required this.linearGradient, this.child});

  final LinearGradient linearGradient;
  final Widget? child;

  @override
  ShimmerState createState() => ShimmerState();
}

class ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();

    _shimmerController = AnimationController.unbounded(vsync: this)
      ..repeat(min: -0.5, max: 1.5, period: const Duration(milliseconds: 1000));
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

// code-excerpt-closing-bracket

  LinearGradient get gradient => LinearGradient(
        colors: widget.linearGradient.colors,
        stops: widget.linearGradient.stops,
        begin: widget.linearGradient.begin,
        end: widget.linearGradient.end,
        transform: _SlidingGradientTransform(slidePercent: _shimmerController.value),
      );

  bool get isSized => (context.findRenderObject() as RenderBox).hasSize;

  Size get size => (context.findRenderObject() as RenderBox).size;

  Offset getDescendantOffset({
    required RenderBox descendant,
    Offset offset = Offset.zero,
  }) {
    final shimmerBox = context.findRenderObject() as RenderBox;
    return descendant.localToGlobal(offset, ancestor: shimmerBox);
  }

  Listenable get shimmerChanges => _shimmerController;

  @override
  Widget build(BuildContext context) {
    return widget.child ?? const SizedBox();
  }
}

class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform({
    required this.slidePercent,
  });

  final double slidePercent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(bounds.width * slidePercent, 0.0, 0.0);
  }
}

class ShimmerLoading extends StatefulWidget {
  const ShimmerLoading({
    super.key,
    required this.isLoading,
    required this.child,
  });

  final bool isLoading;
  final Widget child;

  @override
  State<ShimmerLoading> createState() => _ShimmerLoadingState();
}

class _ShimmerLoadingState extends State<ShimmerLoading> {
  Listenable? _shimmerChanges;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_shimmerChanges != null) {
      _shimmerChanges!.removeListener(_onShimmerChange);
    }
    _shimmerChanges = Shimmer.of(context)?.shimmerChanges;
    if (_shimmerChanges != null) {
      _shimmerChanges!.addListener(_onShimmerChange);
    }
  }

  @override
  void dispose() {
    _shimmerChanges?.removeListener(_onShimmerChange);
    super.dispose();
  }

  void _onShimmerChange() {
    if (widget.isLoading) {
      setState(() {
        // update the shimmer painting.
      });
    }
  }

// code-excerpt-closing-bracket

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading) {
      return widget.child;
    }

    // Collect ancestor shimmer info.
    final shimmer = Shimmer.of(context)!;
    if (!shimmer.isSized) {
      // The ancestor Shimmer widget has not laid
      // itself out yet. Return an empty box.
      return const SizedBox();
    }
    final shimmerSize = shimmer.size;
    final gradient = shimmer.gradient;
    final offsetWithinShimmer = shimmer.getDescendantOffset(
      descendant: context.findRenderObject() as RenderBox,
    );

    return ShaderMask(
      blendMode: BlendMode.srcATop,
      shaderCallback: (bounds) {
        return gradient.createShader(
          Rect.fromLTWH(
            -offsetWithinShimmer.dx,
            -offsetWithinShimmer.dy,
            shimmerSize.width,
            shimmerSize.height,
          ),
        );
      },
      child: widget.child,
    );
  }
}

class CustomShimmerLoading extends StatelessWidget {
  final double width;
  final double height;

  const CustomShimmerLoading({Key? key, required this.width, required this.height}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      isLoading: true,
      child: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(6))),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(Assets.packages_mf_flutter_icons_appreciate_logo_png, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
