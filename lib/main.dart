import 'package:flutter/material.dart';
import 'package:payment_app/Feature/cart/presentation/view/cart_view.dart';
import 'package:payment_app/Feature/cart/presentation/view/payment_details_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Payment App',
      debugShowCheckedModeBanner: false,
      home: PaymentDetailsView(),
    );
  }
}


