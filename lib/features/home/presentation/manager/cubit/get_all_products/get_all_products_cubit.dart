import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/features/home/data/home_repo/home_repo.dart';
import 'package:hungry/features/home/presentation/manager/cubit/get_all_products/get_all_products_states.dart';

class GetAllProductsCubit extends Cubit<GetAllProductsStates> {
  final HomeRepo homeRepo;
  GetAllProductsCubit({required this.homeRepo})
    : super(GetAllProductsInitialState());

  Future<void> getAllProducts() async {
    final result = await homeRepo.getAllProducts();
    result.fold(
      (error) {
        emit(GetAllProductsFailureState(errMessage: error.errMessage));
      },
      (product) {
        emit(GetAllProductsSuccessState(products: product));
      },
    );
  }
}
