import 'airport.dart';

class Offer {
  const Offer(this.origin, this.destination, this.date, this.price, this.image);

  final Airport origin;
  final Airport destination;
  final DateTime date;
  final int price;
  final String image;
  String get route => '${origin.city} → ${destination.city}';
}
