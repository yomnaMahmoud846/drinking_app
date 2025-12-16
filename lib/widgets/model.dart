class DrinkModel {
  final String image;
  final String name;
  final String title;
  final String price;
  DrinkModel({
    required this.image,
    required this.name,
    required this.title,
    required this.price,
  });

  static List<DrinkModel> drinks = [
    DrinkModel(
      image: "images/Brownie Island.png",
      name: "Milkshake",
      title: "20 flavours of cups",
      price: "20",
    ),
    DrinkModel(
      image: "images/Banana.png",
      name: "salted Caramel",
      title: "20 flavours of cups",
      price: "50",
    ),
    DrinkModel(
      image: "images/Chocolate.png",
      name: "Caramel",
      title: "20 flavours of cups",
      price: "60",
    ),
    DrinkModel(
      image: "images/Banana.png",
      name: "Brawnie Island",
      title: "20 flavours of cups",
      price: "100",
    ),
    DrinkModel(
      image: "images/Chocolate.png",
      name: "Milkshake",
      title: "20 flavours of cups",
      price: "80",
    ),
  ];
}
