class RootStates {}

class RootInitailState extends RootStates {}

class RootUpdatedState extends RootStates {
  final int index;

  RootUpdatedState({required this.index});
}
