import '../domain/airport.dart';
import '../domain/baggage.dart';
import '../domain/booking.dart';
import '../domain/booking_draft.dart';
import '../domain/booking_exception.dart';
import '../domain/cabin.dart';
import '../domain/fare.dart';
import '../domain/flight.dart';
import '../domain/passenger.dart';
import '../domain/trip_status.dart';
import 'flight_service.dart';

class BookingService {
  BookingService(this.flights);

  final FlightService flights;
  final List<({String account, Booking booking})> _bookings = [];
  static const cabinRows = 10;
  static const cabinColumns = ['A', 'B', 'C', 'D'];
  static const _occupied = ['1D', '2A', '3C', '4B', '5A', '5D', '8B', '9C'];

  List<Booking> forAccount(String account) => List.unmodifiable(
    _bookings
        .where((entry) => entry.account == account)
        .map((entry) => entry.booking),
  );

  bool isSeatAvailable(Flight flight, String seat) {
    if (_occupied.contains(seat)) return false;
    return !_bookings.any(
      (entry) =>
          entry.booking.status != TripStatus.canceled &&
          (entry.booking.seats[flight.inventoryKey]?.contains(seat) ?? false),
    );
  }

  Booking confirm(BookingDraft draft, String account) {
    if (draft.outbound == null ||
        (draft.query.roundTrip && draft.inbound == null)) {
      throw const BookingException(
        'Selecciona los vuelos de todos los trayectos.',
      );
    }
    if (draft.fare == null || !draft.hasPassengerDetails) {
      throw const BookingException(
        'Completa la tarifa y los datos de cada pasajero.',
      );
    }
    final seats = <String, List<String>>{};
    for (final flight in draft.flights) {
      final assigned = draft.seatsFor(flight);
      if (assigned.length != draft.query.passengerCount ||
          assigned.any((seat) => !isSeatAvailable(flight, seat))) {
        throw const BookingException(
          'Elige un asiento disponible por pasajero y trayecto.',
        );
      }
      seats[flight.inventoryKey] = assigned;
    }

    final reference = 'UA-${1000 + _bookings.length}';
    final booking = Booking(
      reference: reference,
      flights: draft.flights,
      seats: seats,
      fare: draft.fare!,
      passengers: draft.passengers.whereType<Passenger>().toList(),
      baggage: draft.baggage,
      total: draft.total,
      status: TripStatus.confirmed,
    );
    final entry = (account: account, booking: booking);
    _bookings.insert(0, entry);
    return booking;
  }

  bool canCancel(Booking booking) =>
      (booking.status == TripStatus.confirmed ||
          booking.status == TripStatus.upcoming) &&
      booking.outbound.departureInstant.isAfter(DateTime.now());

  bool cancel(Booking booking, String account) {
    final ownsBooking = _bookings.any(
      (entry) => entry.account == account && entry.booking == booking,
    );
    if (!ownsBooking || !canCancel(booking)) return false;
    booking.status = TripStatus.canceled;
    return true;
  }

  void seedDemoTrips() {
    const account = 'demo@unionair.com';
    const passenger = Passenger(
      'Ana',
      'Torres',
      '1234567890',
      account,
      '+57 300 555 0100',
    );

    void addTrip(
      String reference,
      Airport origin,
      Airport destination,
      DateTime date,
      TripStatus status,
    ) {
      final flight = Flight(
        code: 'UA-${origin.code}${destination.code}00',
        origin: origin,
        destination: destination,
        date: date,
        departure: '09:15',
        arrival: '10:25',
        duration: '1h 10m',
        basePrice: 189900,
        recommendedFare: Fare.basic,
        travelClass: Cabin.economy,
      );
      _bookings.add((
        account: account,
        booking: Booking(
          reference: reference,
          flights: [flight],
          seats: {
            flight.inventoryKey: ['5B'],
          },
          fare: Fare.basic,
          passengers: [passenger],
          baggage: Baggage.none,
          total: 229800,
          status: status,
        ),
      ));
    }

    addTrip(
      'UA-7M31D',
      Airport.bogota,
      Airport.cartagena,
      flights.daysFromToday(42),
      TripStatus.upcoming,
    );
    addTrip(
      'UA-1Q55N',
      Airport.medellin,
      Airport.cali,
      flights.daysFromToday(-12),
      TripStatus.completed,
    );
  }
}
