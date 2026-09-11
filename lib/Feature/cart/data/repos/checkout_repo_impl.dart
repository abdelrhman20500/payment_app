import 'package:dartz/dartz.dart';
import 'package:payment_app/Core/errors/failure.dart';
import 'package:payment_app/Core/utilis/stripe_service.dart';
import 'package:payment_app/Feature/cart/data/models/payment_intent_input_model.dart';
import 'package:payment_app/Feature/cart/data/repos/checkout_repo.dart';

class CheckoutRepoImpl extends CheckoutRepo{
  final StripeService stripeService = StripeService();
  @override
  Future<Either<Failure, void>> makePayment ({required PaymentIntentInputModel paymentIntentInputModel}) async{
    try {
      await stripeService.makePayment(paymentIntentInputModel: paymentIntentInputModel);
      return right(null);
    }catch (e) {
      return left(ServerFailure(errMessage: e.toString()));
    }
  }

}