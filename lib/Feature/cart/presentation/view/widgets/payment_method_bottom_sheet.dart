import 'package:flutter/material.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/payment_method_list_view.dart';
import 'custom_button_bloc_consumer.dart';

class PaymentMethodBottomSheet extends StatelessWidget {
  const PaymentMethodBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 16,),
          PaymentMethodListView(),
          SizedBox(height: 32,),
          CustomButtonBlocConsumer(),
        ],
      ),
    );
  }
}

