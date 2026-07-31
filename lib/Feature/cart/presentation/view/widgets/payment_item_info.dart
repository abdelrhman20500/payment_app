import 'package:flutter/material.dart';

import '../../../../../Core/utilis/styles.dart';

class PaymentItemInfo extends StatelessWidget {
  const PaymentItemInfo({super.key, required this.text, required this.value});

  final String text, value;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: Styles.style18,),
        Text(value, style: Styles.styleBold18,),

      ],
    );
  }
}
