enum TripStatus {
  confirmed('Confirmada'),
  upcoming('Próximo'),
  completed('Completado'),
  canceled('Cancelada');

  const TripStatus(this.label);
  final String label;
}
