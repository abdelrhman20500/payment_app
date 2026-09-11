import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_app/Feature/cart/presentation/view/thank_you_view.dart';
import 'package:payment_app/Feature/cart/presentation/view_manager/payment_cubit.dart';
import 'package:payment_app/Feature/cart/presentation/view_manager/payment_state.dart';
import '../../../data/models/payment_intent_input_model.dart';
import 'custom_button.dart';

class CustomButtonBlocConsumer extends StatelessWidget {
  const CustomButtonBlocConsumer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PaymentCubit, PaymentState>(
        listener: (context, state) {
          if(state is PaymentSuccess)
            {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>
              const ThankYouView()));
            }
          if(state is PaymentFailure){
            Navigator.pop(context);
            SnackBar snackBar= SnackBar(content: Text(state.errMessage));
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
        },
        builder: (context, state) {
          return CustomButton(
            onTap: (){
              /// Fixed Data ...
              PaymentIntentInputModel paymentIntentInputModel=
              PaymentIntentInputModel(amount: "100", currency: "USD",customerId :"cus_VEygaNRUj2h7Cq");
              BlocProvider.of<PaymentCubit>(context).makePayment(
                  paymentIntentInputModel: paymentIntentInputModel);
            },
              isLoading: state is PaymentLoading ? true : false,
              text: "Continue");
        },
    );
  }
}
