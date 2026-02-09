import '../models/product.dart';

abstract class IMenuRepository {
  Future<List<Product>> getProducts();
}

class MockMenuRepository implements IMenuRepository {
  @override
  Future<List<Product>> getProducts() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Product(name: "Hambúrguer Artesanal", price: 35.0),
      Product(name: "Batata Frita", price: 15.0),
      Product(name: "Suco Natural", price: 10.0),
    ];
  }
}