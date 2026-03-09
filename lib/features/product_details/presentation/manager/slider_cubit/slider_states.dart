class SliderStates {}

class SliderInitialState extends SliderStates {}

class SliderUpdatedState extends SliderStates {
  final double value;

  SliderUpdatedState({required this.value});
}
