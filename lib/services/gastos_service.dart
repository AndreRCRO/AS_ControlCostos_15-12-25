import '../../../core/api/api_client.dart';
import '../../../core/models/gasto_model.dart';

class GastosService {
  final ApiClient _api = ApiClient();

  Future<List<Gasto>> obtenerGastos() async {
    final data = await _api.get('/gastos');
    return (data as List).map((e) => Gasto.fromJson(e)).toList();
  }

  Future<void> crearGasto({
    required double monto,
    required String descripcion,
    required int categoriaId,
    required int tipo,
  }) async {
    await _api.post('/gastos', {
      'monto': monto,
      'descripcion': descripcion,
      'categoriaId': categoriaId,
      'tipo': tipo,
    });
  }

  Future<void> eliminarGasto(int id) async {
    await _api.delete('/gastos/$id');
  }

  Future<void> actualizarGasto({
    required int id,
    required double monto,
    required String descripcion,
    required int categoriaId,
    required int tipo,
  }) async {
    await _api.put('/gastos/$id', {
      'monto': monto,
      'descripcion': descripcion,
      'categoriaId': categoriaId,
      'tipo': tipo,
    });
  }
}
