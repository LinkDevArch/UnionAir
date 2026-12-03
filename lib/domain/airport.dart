enum Airport {
  cali('Cali', 'CLO'),
  bogota('Bogotá', 'BOG'),
  medellin('Medellín', 'MDE'),
  cartagena('Cartagena', 'CTG'),
  barranquilla('Barranquilla', 'BAQ');

  const Airport(this.city, this.code);
  final String city;
  final String code;
  String get label => '$city ($code)';
}
