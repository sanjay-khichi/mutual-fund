import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:flutter/material.dart';

class Loading extends StatelessWidget {
  const Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
          padding: const EdgeInsets.all(20),
          child: CircularProgressIndicator(
            color: buttonColor,
          )),
    );
  }
}
