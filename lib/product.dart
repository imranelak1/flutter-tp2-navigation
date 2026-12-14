import 'package:material_ui/material_ui.dart';

class Product {
  final String name;
  final double price;
  final String description;
  final String category;
  final IconData icon;
  final Color color;

  const Product(
    this.name,
    this.price,
    this.description, {
    required this.category,
    required this.icon,
    required this.color,
  });

  String get formattedPrice => '${price.toStringAsFixed(0)} MAD';
}

const products = [
  Product(
    'Laptop HP',
    9000,
    'Ordinateur portable avec 16 Go de RAM pour travailler sur plusieurs applications à la fois.',
    category: 'Informatique',
    icon: Icons.laptop_mac_rounded,
    color: Color(0xffbad5ff),
  ),
  Product(
    'iPhone 15',
    15000,
    'Smartphone doté d’un écran OLED de 6,1 pouces et d’un port USB-C.',
    category: 'Téléphonie',
    icon: Icons.phone_iphone_rounded,
    color: Color(0xffc9eedc),
  ),
  Product(
    'Casque JBL',
    800,
    'Casque sans fil Bluetooth pour écouter de la musique ou passer des appels.',
    category: 'Audio',
    icon: Icons.headphones_rounded,
    color: Color(0xffffd5a7),
  ),
];
