import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/payment_method/payment_states.dart';

class PaymentCubit extends Cubit<PaymentStates> {
  PaymentCubit() : super(PaymentInitailState());

  void getPaymentMethod(String paymentMethod) {
    
    emit(PaymentUpDatedState(paymentMethod: paymentMethod));
  }
}
