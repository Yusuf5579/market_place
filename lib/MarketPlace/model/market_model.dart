class Product {
  String name;
  String image;
  String title;
  String subTitle;
  double price;
  String quantity;

  Product({
    required this.name,
    required this.image,
    required this.title,
    required this.subTitle,
    required this.price,
    required this.quantity,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    name: json["name"],
    image: json["image"],
    title: json["title"],
    subTitle: json["sub_title"],
    price: json["price"]?.toDouble(),
    quantity: json["quantity"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "image": image,
    "title": title,
    "sub_title": subTitle,
    "price": price,
    "quantity": quantity,
  };
}
