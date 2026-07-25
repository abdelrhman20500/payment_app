import 'package:flutter/material.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/payment_method_item.dart';

class PaymentMethodListView extends StatefulWidget {
  const PaymentMethodListView({super.key});

  @override
  State<PaymentMethodListView> createState() => _PaymentMethodListViewState();
}

class _PaymentMethodListViewState extends State<PaymentMethodListView> {
  final List<String> paymentMethodsItem = const[
    "assets/images/visa.png",
    "assets/images/paypal.png",
    "assets/images/play.png"
  ];
  int activeIndex=0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Center(
        child: ListView.builder(
            shrinkWrap: true,
            itemCount: paymentMethodsItem.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index){
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: GestureDetector(
                  onTap: (){
                    activeIndex = index;
                    setState(() {});
                  },
                  child: PaymentMethodItem(
                    isActive: activeIndex==index,
                    image: paymentMethodsItem[index],
                  ),
                ),
              );
            }),
      ),
    );
  }
}
