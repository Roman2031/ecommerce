class ProductModel {
  final String image;
  final String name;
  final int price;
  final String description;

  ProductModel({
    required this.image,
    required this.name,
    required this.price,
    required this.description,
  });

  static List<ProductModel> product = [
    ProductModel(
      image: 'assets/product/Rectangle 344.png',
      name: 'October',
      price: 200,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: 'assets/product/Rectangle 344 (1).png',
      name: 'Oct',
      price: 140,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: 'assets/product/Rectangle 344 (2).png',
      name: 'Oct',
      price: 100,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: 'assets/product/Rectangle 344 (3).png',
      name: 'Oct',
      price: 120,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: 'assets/product/Rectangle 344 (4).png',
      name: 'Oct',
      price: 300,
      description: "reversible angora cardigan",
    ),
    ProductModel(
      image: 'assets/product/Rectangle 344 (5).png',
      name: 'Oct',
      price: 50,
      description: "reversible angora cardigan",
    ),
  ];
}
