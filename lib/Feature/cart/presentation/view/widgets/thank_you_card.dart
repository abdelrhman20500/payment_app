import 'package:flutter/material.dart';
import 'package:payment_app/Core/utilis/styles.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/payment_item_info.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/total_price.dart';

import 'card_info_widget.dart';

class ThankYouCard extends StatelessWidget {
  const ThankYouCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
          color: const Color(0xffD9D9D9),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
          ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 66.0, left: 22,right: 22),
        child: Column(
          children: [
            Text("Thank you!", style: Styles.style25,),
            Text("Your transaction was successful", style: Styles.style20,),
            const SizedBox(height: 42,),
            const PaymentItemInfo(text: "Data", value: "01/24/2023",),
            const SizedBox(height: 20,),
            const PaymentItemInfo(text: "Time", value: "10:15 AM",),
            const SizedBox(height: 20,),
            const PaymentItemInfo(text: "To", value: "Sam Louis",),
            const Divider(thickness: 2,height: 60,),
            const TotalPrice(text: "Total", value: r"$50.97"),
            const SizedBox(height: 30,),
            const CardInfoWidget(),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.qr_code_scanner, size: 65,),
                Container(
                  height: 58,
                  width: 113,
                  decoration: ShapeDecoration(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: const BorderSide(color: Color(0xff34A853), width: 1.5),
                    )
                  ),
                  child: Align(
                      alignment: Alignment.center,
                      child: Text("PAID", style: Styles.style25.copyWith(color: const Color(0xff34A853)),
                          textAlign: TextAlign.center)),
                )
              ],
            ),
            SizedBox(height: ((MediaQuery.of(context).size.height*0.2 +20)/2)-29,
            ),
          ],
        ),
      ),
    );
  }
}


