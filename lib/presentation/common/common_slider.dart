import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/assets.dart';
import 'colors.dart';

Widget commonSlider(
    {double value = 10, double? max = 10, double? min = 0, Function(num val)? onSlide, required sliderKey}) {
  return Padding(
    padding: const EdgeInsets.only(left: 5, right: 5),
    child: FlutterSlider(
      key: sliderKey,
      trackBar: FlutterSliderTrackBar(
        activeTrackBar: BoxDecoration(color: setColor(light: lightPrimary, dark: darkPrimary)),
        inactiveTrackBar: BoxDecoration(color: inactiveButtonColor),
        activeTrackBarHeight: 2,
        inactiveTrackBarHeight: 2,
      ),
      tooltip: FlutterSliderTooltip(
        disabled: true,
      ),
      values: [value],
      max: max,
      min: min,
      handler: FlutterSliderHandler(
        child: SvgPicture.asset(Assets.packages_mf_flutter_icons_mutual_funds_appreciate_slider_icon_svg),
      ),
      handlerAnimation: const FlutterSliderHandlerAnimation(scale: 1),
      onDragging: (handlerIndex, lowerValue, upperValue) {
        onSlide!(num.parse(lowerValue.toString()));
      },
    ),
  );
}
