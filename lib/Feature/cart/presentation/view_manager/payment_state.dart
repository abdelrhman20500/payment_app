abstract class PaymentState{}
class PaymentInitial extends PaymentState{}
class PaymentLoading extends PaymentState{}
class PaymentFailure extends PaymentState{
  final String errMessage;
  PaymentFailure({required this.errMessage});
}
class PaymentSuccess extends PaymentState{}