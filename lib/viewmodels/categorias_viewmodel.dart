import 'package:flutter/cupertino.dart';

import '../core/models/categoria_model.dart';
import '../services/categorias_service.dart';

class CategoriasViewModel extends ChangeNotifier {
  final CategoriasService _service = CategoriasService();

  List<Categoria> categorias = [];
  bool isLoading = false;

  Future<void> cargarCategorias() async {
    isLoading = true;
    notifyListeners();

    categorias = await _service.obtenerCategorias();

    isLoading = false;
    notifyListeners();
  }

  Future<void> agregarCategoria(String nombre) async {
    await _service.crearCategoria(nombre);
    await cargarCategorias();
  }
}