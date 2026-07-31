import 'package:flutter/material.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/payment_details_view_body.dart';
import '../../../../Core/utilis/styles.dart';

class PaymentDetailsView extends StatelessWidget {
  const PaymentDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: InkWell(
            onTap: ()
            {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back, size: 35,color: Colors.black,)),
        centerTitle: true,
        title: Text("Payment Details", style: Styles.style25),
      ),
      body: const PaymentDetailsViewBody(),
    );
  }
}

