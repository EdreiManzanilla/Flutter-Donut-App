import 'package:flutter/material.dart'; 

class Donut {
final String id;
final String name;
final String description;
final double price;
final String image; // asset path, e.g. assets/images/donut1.png
final String category;
final Color color;


Donut({
required this.id,
required this.name,
required this.description,
required this.price,
required this.image,
required this.category,
required this.color,
});
}