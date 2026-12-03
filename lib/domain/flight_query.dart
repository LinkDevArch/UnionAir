import 'airport.dart';
import 'cabin.dart';

class FlightQuery {
  static const passengerOptions = [1, 2, 3, 4];

  static String passengerLabel(int count) =>
      count == 1 ? '1 adulto' : '$count adultos';

  const FlightQuery({
    required this.origin,
    required this.destination,
    required this.departure,
    required this.travelClass,
    required this.passengerCount,
    this.returnDate,
  });

  final Airport origin;
  final Airport destination;
  final DateTime departure;
  final DateTime? returnDate;
  final Cabin travelClass;
  final int passengerCount;

  bool get roundTrip => returnDate != null;
  String get typeLabel => roundTrip ? 'Ida y vuelta' : 'Solo ida';
  String get partyLabel => passengerLabel(passengerCount);

  String? validate(DateTime today) {
    if (origin == destination) {
      return 'Selecciona un origen y un destino distintos.';
    }
    if (departure.isBefore(today)) {
      return 'La salida no puede estar en el pasado.';
    }
    if (returnDate case final date? when !date.isAfter(departure)) {
      return 'El regreso debe ser posterior a la salida.';
    }
    return null;
  }
}
