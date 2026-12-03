enum Fare {
  basic('Basic', 0, [
    'Equipaje personal',
    'Cambios no incluidos',
    'Sin selección preferencial',
  ]),
  plus('Plus', 20000, [
    'Equipaje de mano',
    '1 maleta en bodega 23 kg',
    'Selección de asiento',
  ]),
  flex('Flex', 90000, [
    'Cambios permitidos',
    'Reembolso parcial',
    'Equipaje completo',
  ]);

  const Fare(this.label, this.surcharge, this.benefits);
  final String label;
  final int surcharge;
  final List<String> benefits;

  int price(int basePrice) => basePrice + surcharge;
}
