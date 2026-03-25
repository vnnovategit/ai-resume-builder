import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async {
    return const [
      Product(id: '1', title: 'Resume Score', description: 'Analyze job-fit quality'),
      Product(id: '2', title: 'AI Rewrite', description: 'Improve summary and achievements'),
    ];
  }
}
