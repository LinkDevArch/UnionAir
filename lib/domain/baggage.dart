enum Baggage {
  none('Sin equipaje adicional', 0),
  checked('1 maleta en bodega 23 kg', 79900);

  const Baggage(this.label, this.price);
  final String label;
  final int price;
}
