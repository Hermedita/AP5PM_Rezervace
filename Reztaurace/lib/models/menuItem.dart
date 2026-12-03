class MenuItem {
  final int id;
  final int restaurantid;
  final String name;
  final String image;
  final int price;
  final String csDescription;
  final String enDescription;

  const MenuItem({
    required this.id,
    required this.restaurantid,
    required this.name,
    required this.image,
    required this.price,
    required this.csDescription,
    required this.enDescription
  });
}