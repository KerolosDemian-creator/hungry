import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/root/presentation/manager/cubit/root_states.dart';

class RootCubit extends Cubit<RootStates> {
  RootCubit() : super(RootInitailState());
  void getIndex(int index) {
    emit(RootUpdatedState(index: index));
  }
}
