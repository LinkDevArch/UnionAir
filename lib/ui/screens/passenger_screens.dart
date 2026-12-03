import 'package:material_ui/material_ui.dart';

import '../../data/booking_service.dart';
import '../../domain/baggage.dart';
import '../../domain/booking_draft.dart';
import '../../domain/passenger.dart';
import '../feedback/selection_feedback.dart';
import '../formatters/display_formatters.dart';
import '../layout/app_page.dart';
import '../layout/responsive.dart';
import '../theme/colors.dart';
import '../widgets/action_button.dart';
import '../widgets/art_icon.dart';
import '../widgets/copy.dart';
import '../widgets/heading.dart';
import '../widgets/info_tile.dart';
import '../widgets/label_value.dart';
import '../widgets/panel.dart';
import '../widgets/segments.dart';
import '../widgets/status_pill.dart';
import '../widgets/tap_surface.dart';

class SeatScreen extends StatefulWidget {
  const SeatScreen({
    super.key,
    required this.service,
    required this.draft,
    required this.onContinue,
  });
  final BookingService service;
  final BookingDraft draft;
  final VoidCallback onContinue;

  @override
  State<SeatScreen> createState() => _SeatScreenState();
}

class _SeatScreenState extends State<SeatScreen> {
  int _leg = 0;
  int _traveler = 0;

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    final flight = draft.flights[_leg];
    final selected = draft.seatFor(flight, _traveler);
    final assigned = draft.seatsFor(flight);
    final passengerCount = draft.query.passengerCount;

    void proceed() {
      for (final (leg, option) in draft.flights.indexed) {
        for (var traveler = 0; traveler < passengerCount; traveler++) {
          if (draft.seatFor(option, traveler) == null) {
            setState(() {
              _leg = leg;
              _traveler = traveler;
            });
            return;
          }
        }
      }
      widget.onContinue();
    }

    return AppPage(
      footer: ActionButton('Continuar', selected == null ? null : proceed),
      children: responsiveColumns(
        context,
        firstFlex: 4,
        secondFlex: 6,
        mobileGap: 12,
        first: [
          Panel(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                InfoTile(
                  _leg == 0 ? 'Ida' : 'Regreso',
                  flight.route,
                  icon: _leg == 0 ? 'takeoff' : 'landing',
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: InfoTile(
                        'Fecha',
                        dateLabel(flight.date, weekday: true, year: true),
                        icon: 'calendar',
                      ),
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      flex: 2,
                      child: InfoTile('Tarifa', draft.fare!.label, icon: 'tag'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 21),
          const Heading('Selecciona tu asiento', size: 20),
          const SizedBox(height: 10),
          if (draft.flights.length > 1) ...[
            Segments(
              labels: const ['Ida', 'Regreso'],
              index: _leg,
              onChange: (value) => setState(() => _leg = value),
            ),
            const SizedBox(height: 10),
          ],
          if (passengerCount > 1) ...[
            Copy('Pasajero ${_traveler + 1} de $passengerCount', size: 13),
            const SizedBox(height: 6),
            Segments(
              labels: [
                for (var index = 0; index < passengerCount; index++)
                  '${index + 1}${draft.seatFor(flight, index) == null ? '' : ' ✓'}',
              ],
              index: _traveler,
              onChange: (value) => setState(() => _traveler = value),
            ),
            const SizedBox(height: 10),
          ],
          const Panel(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            radius: 14,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: 6,
              spacing: 8,
              children: [
                _Legend('Disponible', Colors.white, ' '),
                _Legend('Ocupado', Color(0xFFBDC7D4), '×'),
                _Legend('Seleccionado', blue, '✓'),
              ],
            ),
          ),
        ],
        second: [
          Panel(
            child: Align(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: usesDesktopLayout(context) ? 420 : 282,
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Expanded(
                          child: Copy('A', size: 11, align: TextAlign.center),
                        ),
                        Expanded(
                          child: Copy('B', size: 11, align: TextAlign.center),
                        ),
                        SizedBox(width: 29),
                        Expanded(
                          child: Copy('C', size: 11, align: TextAlign.center),
                        ),
                        Expanded(
                          child: Copy('D', size: 11, align: TextAlign.center),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    for (var row = 1; row <= BookingService.cabinRows; row++)
                      Row(
                        children: [
                          for (final (index, letter)
                              in BookingService.cabinColumns.indexed) ...[
                            if (index == 2)
                              SizedBox(
                                width: 29,
                                child: Copy(
                                  '$row',
                                  size: 10,
                                  align: TextAlign.center,
                                  color: muted,
                                ),
                              ),
                            Expanded(
                              child: _Seat(
                                seat: '$row$letter',
                                selected: selected == '$row$letter',
                                available:
                                    selected == '$row$letter' ||
                                    (!assigned.contains('$row$letter') &&
                                        widget.service.isSeatAvailable(
                                          flight,
                                          '$row$letter',
                                        )),
                                onSelect: () => setState(
                                  () => draft.selectSeat(
                                    flight,
                                    _traveler,
                                    '$row$letter',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Panel(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: fieldColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const ArtIcon('seat'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Copy('Asiento elegido', size: 11, color: muted),
                      Copy(
                        selected ?? '—',
                        size: 21,
                        color: blue,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                if (selected != null)
                  StatusPill(
                    selected.endsWith('B') || selected.endsWith('C')
                        ? 'Pasillo'
                        : 'Ventana',
                    color: muted,
                    background: fieldColor,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend(this.label, this.color, this.mark);
  final String label;
  final Color color;
  final String mark;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 15,
        height: 15,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
          border: Border.all(
            color: color == Colors.white ? const Color(0xFFA6B6CB) : color,
          ),
        ),
        alignment: Alignment.center,
        child: Copy(mark, size: 10, color: Colors.white),
      ),
      const SizedBox(width: 5),
      Copy(label, size: 10, color: muted),
    ],
  );
}

class _Seat extends StatelessWidget {
  const _Seat({
    required this.seat,
    required this.selected,
    required this.available,
    required this.onSelect,
  });
  final String seat;
  final bool selected;
  final bool available;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? blue
        : available
        ? Colors.white
        : const Color(0xFFBDC7D4);
    return Semantics(
      button: true,
      enabled: available,
      selected: selected,
      label:
          'Asiento $seat, ${selected
              ? 'seleccionado'
              : available
              ? 'disponible'
              : 'ocupado'}',
      child: Material(
        color: Colors.transparent,
        child: TapSurface(
          borderRadius: BorderRadius.circular(6),
          tint: selected ? Colors.white : blue,
          onTap: available
              ? () {
                  if (selected) return;
                  playSelectionFeedback();
                  onSelect();
                }
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
            child: Ink(
              height: 28,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: available && !selected
                      ? const Color(0xFFA6B6CB)
                      : color,
                ),
              ),
              child: Center(
                child: ExcludeSemantics(
                  child: Copy(
                    selected
                        ? seat
                        : available
                        ? ''
                        : '×',
                    size: 12,
                    weight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PassengerScreen extends StatefulWidget {
  const PassengerScreen({
    super.key,
    required this.draft,
    required this.onContinue,
  });
  final BookingDraft draft;
  final VoidCallback onContinue;

  @override
  State<PassengerScreen> createState() => _PassengerScreenState();
}

class _PassengerScreenState extends State<PassengerScreen> {
  bool _validationAttempted = false;
  final _form = GlobalKey<FormState>();
  late final _travelers = widget.draft.passengers
      .map(_PassengerFields.new)
      .toList();

  @override
  void dispose() {
    for (final traveler in _travelers) {
      traveler.dispose();
    }
    super.dispose();
  }

  void _save() {
    for (final (index, traveler) in _travelers.indexed) {
      widget.draft.passengers[index] = traveler.read();
    }
  }

  void _onFormChanged() {
    _save();
    if (_validationAttempted) setState(() {});
  }

  void _proceed() {
    if (!_form.currentState!.validate()) {
      setState(() => _validationAttempted = true);
      return;
    }
    FocusScope.of(context).unfocus();
    _save();
    widget.onContinue();
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    return AppPage(
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_validationAttempted && !draft.hasPassengerDetails) ...[
            Semantics(
              liveRegion: true,
              child: Copy(
                _travelers.length == 1
                    ? 'Revisa los datos del pasajero.'
                    : 'Revisa los datos de los pasajeros.',
                size: 12,
                color: danger,
              ),
            ),
            const SizedBox(height: 6),
          ],
          ActionButton('Continuar', _proceed),
        ],
      ),
      children: responsiveColumns(
        context,
        firstFlex: 6,
        secondFlex: 5,
        mobileGap: 23,
        first: [
          Heading(
            _travelers.length == 1
                ? 'Datos del pasajero'
                : 'Datos de los pasajeros',
            subtitle: 'Completa la información para tu reserva',
          ),
          const SizedBox(height: 16),
          Form(
            key: _form,
            onChanged: _onFormChanged,
            autovalidateMode: _validationAttempted
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              children: [
                for (final (index, traveler) in _travelers.indexed) ...[
                  if (index > 0) const SizedBox(height: 12),
                  _travelerPanel(traveler, index),
                ],
              ],
            ),
          ),
        ],
        second: [
          const Heading('Equipaje adicional', size: 21),
          const SizedBox(height: 13),
          Panel(
            padding: const EdgeInsets.all(11),
            child: Column(
              children: [
                for (final baggage in Baggage.values)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: baggage == Baggage.none ? 8 : 0,
                    ),
                    child: _BaggageOption(
                      baggage: baggage,
                      selected: draft.baggage == baggage,
                      onSelect: () => setState(() => draft.baggage = baggage),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Panel(
            child: LabelValue(
              'Total parcial',
              money(draft.faresTotal + draft.baggage.price),
              accent: true,
            ),
          ),
        ],
      ),
    );
  }

  Widget _travelerPanel(_PassengerFields traveler, int index) => Panel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_travelers.length > 1) ...[
          Heading('Pasajero ${index + 1}', size: 16),
          const SizedBox(height: 10),
        ],
        _field(
          'Nombres',
          'Ana',
          traveler.first,
          (value) => value.isNotEmpty,
          'Ingresa los nombres.',
        ),
        _field(
          'Apellidos',
          'Torres',
          traveler.last,
          (value) => value.isNotEmpty,
          'Ingresa los apellidos.',
        ),
        _field(
          'Documento',
          'Número de documento',
          traveler.document,
          Passenger.validDocument,
          'Ingresa el documento.',
        ),
        _field(
          'Correo electrónico',
          'nombre@correo.com',
          traveler.email,
          Passenger.validEmail,
          'Ingresa un correo válido.',
          keyboard: TextInputType.emailAddress,
        ),
        _field(
          'Teléfono',
          '+57 300 555 0100',
          traveler.phone,
          Passenger.validPhone,
          'Ingresa el teléfono.',
          keyboard: TextInputType.phone,
          last: index == _travelers.length - 1,
        ),
      ],
    ),
  );

  Widget _field(
    String label,
    String placeholder,
    TextEditingController controller,
    bool Function(String) valid,
    String error, {
    TextInputType? keyboard,
    bool last = false,
  }) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(8)),
      borderSide: BorderSide.none,
    );
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Copy(label, size: 12),
          const SizedBox(height: 4),
          TextFormField(
            controller: controller,
            style: const TextStyle(fontSize: 14, color: navy),
            keyboardType: keyboard,
            textInputAction: last ? TextInputAction.done : TextInputAction.next,
            onFieldSubmitted: last ? (_) => _proceed() : null,
            validator: (value) => valid(value?.trim() ?? '') ? null : error,
            decoration: InputDecoration(
              hintText: placeholder,
              hintStyle: const TextStyle(fontSize: 13, color: muted),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              border: border,
              focusedBorder: border.copyWith(
                borderSide: const BorderSide(color: blue),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PassengerFields {
  _PassengerFields(Passenger? passenger)
    : first = TextEditingController(text: passenger?.firstName),
      last = TextEditingController(text: passenger?.lastName),
      document = TextEditingController(text: passenger?.document),
      email = TextEditingController(text: passenger?.email),
      phone = TextEditingController(text: passenger?.phone);

  final TextEditingController first;
  final TextEditingController last;
  final TextEditingController document;
  final TextEditingController email;
  final TextEditingController phone;

  Passenger read() => Passenger(
    first.text.trim(),
    last.text.trim(),
    document.text.trim(),
    email.text.trim(),
    phone.text.trim(),
  );

  void dispose() {
    for (final controller in [first, last, document, email, phone]) {
      controller.dispose();
    }
  }
}

class _BaggageOption extends StatelessWidget {
  const _BaggageOption({
    required this.baggage,
    required this.selected,
    required this.onSelect,
  });
  final Baggage baggage;
  final bool selected;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    child: Material(
      color: selected ? paleBlue : fieldColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: selected ? blue : Colors.transparent),
      ),
      child: TapSurface(
        onTap: () {
          if (selected) return;
          playSelectionFeedback();
          onSelect();
        },
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                size: 18,
                color: selected ? blue : muted,
              ),
              const SizedBox(width: 8),
              Expanded(child: Copy(baggage.label, size: 12)),
              Copy(money(baggage.price), size: 14, weight: FontWeight.w600),
            ],
          ),
        ),
      ),
    ),
  );
}
