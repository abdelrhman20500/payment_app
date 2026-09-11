import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_app/Core/utilis/styles.dart';
import 'package:payment_app/Feature/cart/data/repos/checkout_repo_impl.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/custom_button.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/order_info_item.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/payment_method_bottom_sheet.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/total_price.dart';
import 'package:payment_app/Feature/cart/presentation/view_manager/payment_cubit.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, size: 35,color: Colors.black,),
        centerTitle: true,
        title: Text("My Cart", style: Styles.style25),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 18,),
            Expanded(child: Image.asset("assets/images/order.png",fit: BoxFit.fill,)),
            const SizedBox(height: 18,),
            const OrderInfoItem(text: "Order Subtotal", value: r"$42.97"),
            const SizedBox(height: 4,),
            const OrderInfoItem(text: "Discount", value: r"$40"),
            const SizedBox(height: 4,),
            const OrderInfoItem(text: "Shipping", value: r"$8"),
            const Divider(thickness: 2,height: 34,),
            const TotalPrice(text: "Total", value: r"$50.50"),
            const SizedBox(height: 16,),
            CustomButton(
              text: "Complete Payment",
              onTap: () {
                showModalBottomSheet(
                    context: context,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)
                    ),
                    builder: (context)
                {
                  return BlocProvider(
                      create: (context) => PaymentCubit(CheckoutRepoImpl()),
                      child: const PaymentMethodBottomSheet());
                });
              },
            ),
            const SizedBox(height: 16,),
          ],
        ),
      ),
    );
  }
}

