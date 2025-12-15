
import 'package:flutter/cupertino.dart';

import '../core/models/presupuesto_model.dart';
import '../services/presupuesto_service.dart';

class PresupuestoViewModel extends ChangeNotifier {
  final PresupuestoService _service = PresupuestoService();

  PresupuestoResumen? resumen;
  bool isLoading = false;

  Future<void> cargarResumen(int mes, int anio) async {
    isLoading = true;
    notifyListeners();

    resumen = await _service.obtenerResumen(mes, anio);

    isLoading = false;
    notifyListeners();
  }

  Future<void> guardar(double monto) async {
    final now = DateTime.now();

    await _service.guardarPresupuesto(
      mes: now.month,
      anio: now.year,
      monto: monto,
    );

    await cargarResumen(now.month, now.year);
  }



}