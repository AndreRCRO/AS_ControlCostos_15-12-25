class PresupuestoResumen {
  final double totalGastado;
  final double presupuesto;
  final double restante;
  final double porcentajeUsado;

  PresupuestoResumen({
    required this.totalGastado,
    required this.presupuesto,
    required this.restante,
    required this.porcentajeUsado,
  });

  factory PresupuestoResumen.fromJson(Map<String, dynamic> json) {
    return PresupuestoResumen(
      totalGastado: (json['totalGastado'] as num).toDouble(),
      presupuesto: (json['presupuesto'] as num).toDouble(),
      restante: (json['restante'] as num).toDouble(),
      porcentajeUsado: (json['porcentajeUsado'] as num).toDouble(),
    );
  }
}
