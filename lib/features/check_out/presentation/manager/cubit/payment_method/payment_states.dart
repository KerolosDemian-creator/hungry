class PaymentStates {}

class PaymentInitailState extends PaymentStates {}

class PaymentUpDatedState extends PaymentStates {
  final String paymentMethod;

  PaymentUpDatedState({required this.paymentMethod});
}
