class Products {
  final double price;
  final String imgPath;
  final String location;
  final String name;

  Products({
    required this.price,
    required this.imgPath,
    this.location = "Amman branch",
     required this.name,
  });
}

List<Products> productsList = [
  Products(
    name: "Iphone air",
    price: 966.000,
    imgPath: "assets/img/iphoneair.png",
    location: "Irbid branch",
  ),
  Products(
    name: "Iphone 17 pro max",
    price: 1166.000,
    imgPath: "assets/img/iphone17promax.png",
    location: "Aqaba branch",
  ),
  Products(
    name: "Iphone 17 pro",
    price: 1166.000,
    imgPath: "assets/img/iphone17pro.png",
    location: "Zarqa branch",
  ),
  Products(
    name: "Iphone 17",
    price: 779.000,
    imgPath: "assets/img/iphone17.png",
    location: "Ajloun branch",
  ),
  Products(
    name: "Honor Magic",
    price: 760.000,
    imgPath: "assets/img/HonorMagic.png",
  ),
  Products(
    name: "Honor 400 Pro",
    price: 459.000,
    imgPath: "assets/img/Honor400Pro.png",
  ),
  Products(
    name: "Honor 200 Pro",
    price: 1166.99,
    imgPath: "assets/img/Honor200Pro.png",
  ),
  Products(name: "DOOGEE", price: 339.000, imgPath: "assets/img/DOOGEE.png"),
];
