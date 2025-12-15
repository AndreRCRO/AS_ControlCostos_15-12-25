import 'categoria_model.dart';

class Gasto {
  final int id;
  final double monto;
  final String descripcion;
  final DateTime fecha;
  final int tipo;
  final Categoria categoria;

  Gasto({
    required this.id,
    required this.monto,
    required this.descripcion,
    required this.fecha,
    required this.tipo,
    required this.categoria,
  });

  factory Gasto.fromJson(Map<String, dynamic> json) {
    return Gasto(
      id: json['id'],
      monto: (json['monto'] as num).toDouble(),
      descripcion: json['descripcion'],
      fecha: DateTime.parse(json['fecha']),
      tipo: json['tipo'],
      categoria: Categoria.fromJson(json['categoria']),
    );
  }
}
