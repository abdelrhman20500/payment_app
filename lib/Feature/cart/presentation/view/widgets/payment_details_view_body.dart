import 'package:flutter/material.dart';
import 'package:payment_app/Feature/cart/presentation/view/thank_you_view.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/custom_button.dart';
import 'package:payment_app/Feature/cart/presentation/view/widgets/payment_method_list_view.dart';
import 'custom_credit_card.dart';

class PaymentDetailsViewBody extends StatefulWidget {
  const PaymentDetailsViewBody({super.key});

  @override
  State<PaymentDetailsViewBody> createState() => _PaymentDetailsViewBodyState();
}

class _PaymentDetailsViewBodyState extends State<PaymentDetailsViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autoValidateMode =AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child:PaymentMethodListView(),
        ),
        SliverToBoxAdapter(
          child: CustomCreditCard(formKey: formKey,autoValidateMode: autoValidateMode,),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24.0, left: 16.0, right: 16.0),
                child: CustomButton(
                  text: "Pay",
                  onTap: (){
                    if(formKey.currentState!.validate()){
                      formKey.currentState!.save();
                    }else{
                      autoValidateMode= AutovalidateMode.always;
                      setState(() {});
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>
                      const ThankYouView()));
                    }
                  },
                ),
              )),
        ),
      ],
    );
  }
}

