class ProductModel {
  final int id;
  final String name;
  final num price;
  final String image;
  final String description;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class Products {
  final List<ProductModel> product;

  new({required this.product});
  factory Products.fromjson(Map json) {
    final templist = json["data"]
        .map<ProductModel>(
          (product) => ProductModel(
            id: product["id"],
            name: product["name"],
            price: product["price"],
            image: product["image"],
            description: product["description"],
          ),
        )
        .toList();
    return Products(product: templist);
  }
}
