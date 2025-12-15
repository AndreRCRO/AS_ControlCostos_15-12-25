import '../core/api/api_client.dart';
import '../core/models/categoria_model.dart';

class CategoriasService {
  final ApiClient _api = ApiClient();

  Future<List<Categoria>> obtenerCategorias() async {
    final data = await _api.get('/categorias');
    return (data as List)
        .map((e) => Categoria.fromJson(e))
        .toList();
  }

  Future<void> crearCategoria(String nombre) async {
    await _api.post('/categorias', {
      'nombre': nombre,
    });
  }
}