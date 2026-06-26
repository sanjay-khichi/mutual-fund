import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';

Future<void> commonDatePicker(BuildContext context,Function(DateTime) thenAction)async{

  if (!Platform.isIOS) {
    showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              surfaceTint: setColor(light: pureWhite, dark: pureWhite),
              surface: setColor(light: pureWhite, dark: pureWhite),
              primary: setColor(light: lightPrimary, dark: darkPrimary), // header background color
            ),
            hintColor: setColor(light: lightBodyColor, dark: darkBodyTextColor),
            inputDecorationTheme: InputDecorationTheme(
              // labelStyle: TextStyle(color: Colors.pink),
              contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10), // Adjust padding to increase the size
              hintStyle: TextStyle(fontSize: 18), // Adjust font size if necessary
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(color: setColor(light: lightBorderMuteColor , dark: pureWhite)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(color: setColor(light: lightPrimary, dark: darkPrimary)),
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1850),
      lastDate: DateTime.now(),
    ).then((value) => thenAction);
  }
}