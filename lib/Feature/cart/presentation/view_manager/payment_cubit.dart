
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_app/Feature/cart/data/repos/checkout_repo.dart';
import 'package:payment_app/Feature/cart/presentation/view_manager/payment_state.dart';
import '../../data/models/payment_intent_input_model.dart';

class PaymentCubit extends Cubit<PaymentState>{
  PaymentCubit(this.checkoutRepo) :super(PaymentInitial());

  final CheckoutRepo checkoutRepo;

  Future makePayment({required PaymentIntentInputModel paymentIntentInputModel})async{
    emit(PaymentLoading());
    var result =await checkoutRepo.makePayment(paymentIntentInputModel: paymentIntentInputModel);
    result.fold((e){
      print(e.errMessage);
      emit(PaymentFailure(errMessage: e.errMessage));
    }, (_){
      emit(PaymentSuccess());
    });
  }
  @override
  void onChange(Change<PaymentState> change) {
    print(change.toString());
    super.onChange(change);
  }
}