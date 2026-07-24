import 'package:flutter/material.dart';
import '../../../../../Core/utilis/styles.dart';

class TotalPrice extends StatelessWidget {
  const TotalPrice({super.key, required this.text, required this.value});

  final String text;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text, style: Styles.style24,),
        const Spacer(),
        Text(value, style: Styles.style24,),
      ],
    );
  }
}
