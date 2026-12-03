import 'airport.dart';
import 'cabin.dart';
import 'fare.dart';

class Flight {
  const Flight({
    required this.code,
    required this.origin,
    required this.destination,
    required this.date,
    required this.departure,
    required this.arrival,
    required this.duration,
    required this.basePrice,
    required this.recommendedFare,
    required this.travelClass,
  });

  final String code;
  final Airport origin;
  final Airport destination;
  final DateTime date;
  final String departure;
  final String arrival;
  final String duration;
  final int basePrice;
  final Fare recommendedFare;
  final Cabin travelClass;

  DateTime get departureInstant {
    const colombiaUtcOffset = Duration(hours: -5);
    final time = departure.split(':');
    return DateTime.utc(
      date.year,
      date.month,
      date.day,
      int.parse(time[0]),
      int.parse(time[1]),
    ).subtract(colombiaUtcOffset);
  }

  String get route => '${origin.label} → ${destination.label}';
  String get cityRoute => '${origin.city} → ${destination.city}';
  String get timeRange => '$departure – $arrival';
  String get inventoryKey => '$code:${date.year}-${date.month}-${date.day}';
}
