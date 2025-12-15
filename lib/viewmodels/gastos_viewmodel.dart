import 'package:flutter/material.dart';
import '../services/gastos_service.dart';
import '../../../core/models/gasto_model.dart';

class GastosViewModel extends ChangeNotifier {
  final GastosService _service = GastosService();

  List<Gasto> gastos = [];
  bool isLoading = false;

  Future<void> cargarGastos() async {
    isLoading = true;
    notifyListeners();

    gastos = await _service.obtenerGastos();

    isLoading = false;
    notifyListeners();
  }

  Future<void> agregarGasto({
    required double monto,
    required String descripcion,
    required int categoriaId,
    required int tipo,
  }) async {
    await _service.crearGasto(
      monto: monto,
      descripcion: descripcion,
      categoriaId: categoriaId,
      tipo: tipo,
    );
    await cargarGastos();
  }

  Future<void> eliminarGasto(int id) async {
    await _service.eliminarGasto(id);
    gastos.removeWhere((g) => g.id == id);
    notifyListeners();
  }

  Future<void> editarGasto({
    required int id,
    required double monto,
    required String descripcion,
    required int categoriaId,
    required int tipo,
  }) async {
    await _service.actualizarGasto(
      id: id,
      monto: monto,
      descripcion: descripcion,
      categoriaId: categoriaId,
      tipo: tipo,
    );
    await cargarGastos();
  }
}

