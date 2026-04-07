import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/core/models/product_model/product.dart';
import 'package:hungry/features/check_out/data/repos/firestore_repo.dart';
import 'package:hungry/features/check_out/presentation/manager/cubit/firestore_cubit/firestore_states.dart';

class FirestoreCubit extends Cubit<FirestoreStates> {
  FirestoreCubit({required this.firestoreRepo})
    : super(FirestoreInitialState());
  final FirestoreRepo firestoreRepo;

  Future<void> sendDataToFireStore({
    required String id,
    required List<ProductModel> cartList,
  }) async {
    emit(FirestoreLoadingState());
    try {
      await firestoreRepo.sendDataToFireStore(id, cartList);
      emit(FirestoreSuccessState(cartList: cartList));
    } catch (e) {
      emit(FirestoreFailureState(e.toString()));
    }
  }
}
