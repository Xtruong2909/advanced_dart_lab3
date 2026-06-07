import 'dart:async';

class Product {
  int id;
  String name;
  double price;

  Product(this.id, this.name, this.price);

  @override
  String toString() {
    return "Product(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})";
  }
}

// Product Repository
class ProductRepository {
  final StreamController<Product> _controller =
  StreamController<Product>.broadcast();


  final List<Product> _products = [
    Product(1, "Laptop", 1200.0),
    Product(2, "Mouse", 25.5),
    Product(3, "Keyboard", 50.0),
  ];

  Future<List<Product>> getAll() async {
    await Future.delayed(Duration(seconds: 1));
    return _products;
  }


  Stream<Product> liveAdded() {
    return _controller.stream;
  }


  void addProduct(Product product) {
    _products.add(product);
    _controller.add(product);
  }

  void dispose() {
    _controller.close();
  }
}


Future<void> exercise1() async {
  print("===== Exercise 1: Product Model & Repository =====");

  ProductRepository repo = ProductRepository();


  repo.liveAdded().listen((product) {
    print("Live Added: $product");
  });

  List<Product> products = await repo.getAll();

  print("\nAll Products:");
  for (var product in products) {
    print(product);
  }

  repo.addProduct(Product(4, "Monitor", 300.0));
  repo.addProduct(Product(5, "Headphone", 80.0));

  await Future.delayed(Duration(seconds: 1));

  repo.dispose();

  print("");
}