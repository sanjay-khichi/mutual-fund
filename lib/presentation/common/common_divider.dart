import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

import 'colors.dart';

Widget grayDivider() {
  return Divider(
    color: setColor(light: lightFillIndigoBackground, dark: darkFillIndigoBackground),
    thickness: 1,
  );
}
