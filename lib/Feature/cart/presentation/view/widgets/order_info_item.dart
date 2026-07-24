import 'package:flutter/material.dart';

import '../../../../../Core/utilis/styles.dart';

class OrderInfoItem extends StatelessWidget {
  const OrderInfoItem({super.key, required this.text, required this.value});

  final String text;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text, style: Styles.style18,),
        const Spacer(),
        Text(value, style: Styles.style18,),
      ],
    );
  }
}
