import '../core/api/api_client.dart';
import '../core/models/presupuesto_model.dart';

class PresupuestoService {
  final ApiClient _api = ApiClient();

  Future<PresupuestoResumen> obtenerResumen(int mes, int anio) async {
    final data = await _api.get(
      '/presupuestos/resumen?mes=$mes&anio=$anio', // ✅ SIN ñ
    );
    return PresupuestoResumen.fromJson(data);
  }

  Future<void> guardarPresupuesto({
    required int mes,
    required int anio,
    required double monto,
  }) async {
    await _api.post('/presupuestos', {
      'mes': mes,
      'anio': anio,
      'monto': monto,
    });
  }
}
