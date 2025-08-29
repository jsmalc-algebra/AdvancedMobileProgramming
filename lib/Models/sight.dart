import 'package:hive/hive.dart';
part 'sight.g.dart';

@HiveType(typeId: 0)
class Sight{
  @HiveField(0)
  int id;

  @HiveField(1)
  String title;
  
  @HiveField(2)
  String description;

  @HiveField(3)
  String address;

  @HiveField(4)
  double lat;

  @HiveField(5)
  double lng;

  @HiveField(6)
  int rating;

  @HiveField(7)
  String imageUrl;

  late bool isFavorite;

  Sight({
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.lat,
    required this.lng,
    required this.rating,
    required this.imageUrl
  });

  @override
  String toString() {
    return title;
  }

  factory Sight.fromJson(Map<String, dynamic> json) {
    return Sight(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        address: json['address'],
        lat: json['lat'],
        lng: json['lng'],
        rating: json['rating'],
        imageUrl: json['imageUrl']
    );
  }
}