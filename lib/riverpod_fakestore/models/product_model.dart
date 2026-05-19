class Products {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  double rate;
  double count;

  Products({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rate,
    required this.count,
  });

  //Create a Products object using JSON data
  //factory const can return objects
  //factory const  can process/convert data before creating object
  factory Products.fromJson(Map<String, dynamic> json) => Products(
    id: json["id"],
    title: json["title"],
    price: json["price"].toDouble(),
    description: json["description"],
    category: json["category"],
    image: json["image"],
    rate: json["rating"]["rate"].toDouble(),
    count: json["rating"]["count"].toDouble(),
  );
}
