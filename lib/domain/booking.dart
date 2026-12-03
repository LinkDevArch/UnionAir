import 'baggage.dart';
import 'fare.dart';
import 'flight.dart';
import 'passenger.dart';
import 'trip_status.dart';

class Booking {
  Booking({
    required this.reference,
    required List<Flight> flights,
    required Map<String, List<String>> seats,
    required this.fare,
    required List<Passenger> passengers,
    required this.baggage,
    required this.total,
    required this.status,
  }) : flights = List.unmodifiable(flights),
       passengers = List.unmodifiable(passengers),
       seats = Map.unmodifiable(
         seats.map(
           (key, values) => MapEntry(key, List<String>.unmodifiable(values)),
         ),
       );

  final String reference;
  final List<Flight> flights;
  final Map<String, List<String>> seats;
  final Fare fare;
  final List<Passenger> passengers;
  final Baggage baggage;
  final int total;
  TripStatus status;

  Flight get outbound => flights.first;
  Flight? get inbound => flights.length > 1 ? flights[1] : null;
  String seatLabel(Flight flight) =>
      seats[flight.inventoryKey]?.join(', ') ?? '—';
}
