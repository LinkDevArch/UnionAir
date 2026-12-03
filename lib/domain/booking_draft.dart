import 'baggage.dart';
import 'fare.dart';
import 'flight.dart';
import 'flight_query.dart';
import 'passenger.dart';

class BookingDraft {
  BookingDraft(this.query)
    : passengers = List<Passenger?>.filled(query.passengerCount, null);

  final FlightQuery query;
  Flight? outbound;
  Flight? inbound;
  Fare? fare;
  final List<Passenger?> passengers;
  Baggage baggage = Baggage.none;
  final Map<String, List<String?>> _seats = {};

  List<Flight> get flights => [?outbound, ?inbound];
  bool get hasPassengerDetails =>
      passengers.every((passenger) => passenger?.isValid == true);
  int priceFor(Flight flight) =>
      (fare?.price(flight.basePrice) ?? 0) * query.passengerCount;
  int get faresTotal =>
      flights.fold(0, (total, flight) => total + priceFor(flight));
  int get fees => flights.isEmpty ? 0 : 39900 * query.passengerCount;
  int get total => faresTotal + baggage.price + fees;

  String? seatFor(Flight flight, int passenger) =>
      _seats[flight.inventoryKey]?[passenger];

  List<String> seatsFor(Flight flight) =>
      _seats[flight.inventoryKey]?.whereType<String>().toList() ?? [];

  void selectSeat(Flight flight, int passenger, String seat) {
    final seats = _seats.putIfAbsent(
      flight.inventoryKey,
      () => List<String?>.filled(query.passengerCount, null),
    );
    if (seats.contains(seat)) return;
    seats[passenger] = seat;
  }

  void selectFlight(Flight flight, {required bool isReturn}) {
    final previous = isReturn ? inbound : outbound;
    if (previous?.inventoryKey == flight.inventoryKey) return;
    if (previous != null) _seats.remove(previous.inventoryKey);
    if (isReturn) {
      inbound = flight;
    } else {
      outbound = flight;
    }
  }
}
