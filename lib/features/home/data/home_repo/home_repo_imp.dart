import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hungry/core/api/api_service.dart';
import 'package:hungry/core/errors/failure.dart';
import 'package:hungry/core/models/product_model/product.dart';
import 'package:hungry/features/home/data/home_repo/home_repo.dart';

class HomeRepoImp implements HomeRepo {
  final ApiService apiService;

  HomeRepoImp({required this.apiService});
  @override
  Future<Either<Failure, List<ProductModel>>> getAllProducts() async {
    try {
      var data = await apiService.get('products/');
      List<ProductModel> products = [];
      for (var product in data['data']) {
        products.add(ProductModel.fromJson(product));
      }
      return right(products);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(errMessage: e.toString()));
    }
  }
}
