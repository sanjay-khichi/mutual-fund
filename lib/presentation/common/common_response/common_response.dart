import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

class CommonResponse extends StatefulWidget {
  const CommonResponse(
      {super.key,
      this.responseData,
      this.noDataTitle = "No data found",
      this.child,
      this.padding,
      this.shimmerEffect,
      this.noDataWidget,
      this.isFullHeight
      });

  final dynamic responseData;
  final String? noDataTitle;
  final EdgeInsetsGeometry? padding;
  final Widget? child;
  final Widget? shimmerEffect;
  final Widget? noDataWidget;
  final bool? isFullHeight;

  @override
  State<CommonResponse> createState() => _CommonResponseState();
}

class _CommonResponseState extends State<CommonResponse> {
  @override
  Widget build(BuildContext context) {
    if (widget.responseData.status != null &&
        widget.responseData.status == true &&
        (widget.responseData.data == null ||
            (widget.responseData.data is Map && widget.responseData.data.isEmpty) ||
            (widget.responseData.data is List && widget.responseData.data.isEmpty))) {
      return Padding(
        padding: widget.padding ?? EdgeInsets.all(0),
        child: Center(
            child: Text(
          widget.noDataTitle!,
          style: textTheme().titleMedium,
        )),
      );
    }
    else if (widget.responseData.status == false) {
      return widget.noDataWidget ??
          Padding(
            padding: widget.padding ?? EdgeInsets.all(0),
            child: Center(
              child: Text(
                "Something went wrong",
                style: textTheme().titleMedium,
              ),
            ),
          );
    }
    else {
      if (widget.responseData.data == null) {
        return Padding(
          padding: widget.padding ?? EdgeInsets.all(0),
          child: SizedBox(
            height: widget.isFullHeight==true ?MediaQuery.sizeOf(context).height:200,
            child: widget.shimmerEffect ??
                Center(
                  child: CircularProgressIndicator.adaptive(
                    backgroundColor: setColor(light: lightPrimary, dark: darkPrimary),
                  ),
                ),
          ),
        );
      } else {
        return widget.child!;
      }
    }
  }
}
