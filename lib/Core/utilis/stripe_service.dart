import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:payment_app/Core/utilis/api_keys.dart';
import 'package:payment_app/Core/utilis/api_service.dart';
import 'package:payment_app/Feature/cart/data/models/ephemeral_key_model.dart';
import 'package:payment_app/Feature/cart/data/models/payment_intent_input_model.dart';
import 'package:payment_app/Feature/cart/data/models/payment_intent_model.dart';

import '../../Feature/cart/data/models/init_payment_sheet_input_model.dart';

class StripeService {

  final ApiService apiService= ApiService();

  /// create payment intent method
  Future<PaymentIntentModel> createPaymentIntent (PaymentIntentInputModel paymentIntentInputMode)async{
    var response = await apiService.post(body: paymentIntentInputMode.toJson(),
        contentType: Headers.formUrlEncodedContentType,
        url: "https://api.stripe.com/v1/payment_intents",
        token: ApiKeys.secretKey,
    );
    var paymentIntentModel = PaymentIntentModel.fromJson(response.data);
    return paymentIntentModel;
  }

  /// create initPaymentSheet method
  Future initPaymentSheet({required InitPaymentSheetInputModel initPaymentSheetInputModel})async{
   await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          customerEphemeralKeySecret: initPaymentSheetInputModel.ephemeralKeySecret,
          customerId: initPaymentSheetInputModel.customerId,
          paymentIntentClientSecret: initPaymentSheetInputModel.clientSecret,
          merchantDisplayName: "Abdelrhman",
        ),);

  }

  /// Present Payment Sheet method
  Future displayPaymentSheet()async{
    await Stripe.instance.presentPaymentSheet();
  }

  /// this method passing in three methods above ..
  Future makePayment({required PaymentIntentInputModel paymentIntentInputModel})async{
    var paymentIntentModel= await createPaymentIntent(paymentIntentInputModel);
    var ephemeralKeyModel= await createEphemeralKey(customerId: paymentIntentInputModel.customerId);
    var initPaymentSheetInputModel = InitPaymentSheetInputModel(
        clientSecret: paymentIntentModel.clientSecret!,
        customerId: paymentIntentInputModel.customerId,
        ephemeralKeySecret: ephemeralKeyModel.secret!
    );
    await initPaymentSheet(initPaymentSheetInputModel: initPaymentSheetInputModel);
    await displayPaymentSheet();
  }
  Future<EphemeralKeyModel> createEphemeralKey({required String customerId}) async {
    var response = await apiService.post(
      body: {
        "customer": customerId,
      },
      contentType: Headers.formUrlEncodedContentType,
      url: "https://api.stripe.com/v1/ephemeral_keys", 
      token: ApiKeys.secretKey,
      headers: {
        "Authorization": "Bearer ${ApiKeys.secretKey}",
        "Stripe-Version": "2023-08-16",
      },
    );

    var ephemeralKeyModel = EphemeralKeyModel.fromJson(response.data);
    return ephemeralKeyModel;
  }
}