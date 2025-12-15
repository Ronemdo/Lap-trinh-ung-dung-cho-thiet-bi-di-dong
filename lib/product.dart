class Product {
  int id;
  String title;
  dynamic price;
  String description;
  String image;
  String category;
  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.category,
    required this.description,
    required this.image
  });
  factory Product.fromJson(Map<String,dynamic> json){
    return Product(
      id: json['id'], 
      title: json['title'], 
      price: json['price'], 
      category: json ['category'],
      description: json['description'], 
      image: json ['image']
      );
  }
}
