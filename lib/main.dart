import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:payment_app/Core/utilis/api_keys.dart';
import 'package:payment_app/Feature/cart/presentation/view/cart_view.dart';

void main() {
  Stripe.publishableKey = ApiKeys.publishablekey;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Payment App',
      debugShowCheckedModeBanner: false,
      home: CartView(),
    );
  }
}




 /// paymentIntentObject create payment intent (amount , currency, customerId)...
 /// keySecret Create EphemeralKey(CustomerId)...
 /// init payment sheet (merchantDisplayName, paymentIntentClientSecret, EphemeralKey)....
 /// Present the Payment Sheet....
