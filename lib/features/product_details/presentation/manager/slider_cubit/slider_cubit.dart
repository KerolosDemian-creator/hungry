import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/product_details/presentation/manager/slider_cubit/slider_states.dart';

class SliderCubit extends Cubit<SliderStates> {
  SliderCubit() : super(SliderInitialState());
  void getSliderValue(double value) {
    emit(SliderUpdatedState(value: value));
  }
}
