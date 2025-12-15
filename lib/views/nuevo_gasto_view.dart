import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/categorias_viewmodel.dart';
import '../viewmodels/gastos_viewmodel.dart';

class NuevoGastoView extends StatefulWidget {
  const NuevoGastoView({super.key});

  @override
  State<NuevoGastoView> createState() => _NuevoGastoViewState();
}

class _NuevoGastoViewState extends State<NuevoGastoView> {
  final _montoCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  int? categoriaId;

  @override
  void initState() {
    super.initState();
    context.read<CategoriasViewModel>().cargarCategorias();
  }

  @override
  Widget build(BuildContext context) {
    final categoriasVm = context.watch<CategoriasViewModel>();
    final gastosVm = context.read<GastosViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo gasto'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt,
                      size: 64,
                      color: Theme.of(context).primaryColor,
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _montoCtrl,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(fontSize: 18),
                      decoration: const InputDecoration(
                        labelText: 'Monto',
                        prefixIcon: Icon(Icons.attach_money),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _descCtrl,
                      style: const TextStyle(fontSize: 18),
                      decoration: const InputDecoration(
                        labelText: 'Descripción',
                        prefixIcon: Icon(Icons.description),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.white,
                      ),
                      child: DropdownButton<int>(
                        value: categoriaId,
                        hint: const Text('Selecciona una categoría'),
                        isExpanded: true,
                        underline: const SizedBox(),
                        icon: const Icon(Icons.arrow_drop_down),
                        items: categoriasVm.categorias
                            .map((c) => DropdownMenuItem(
                          value: c.id,
                          child: Text(c.nombre),
                        ))
                            .toList(),
                        onChanged: (v) => setState(() => categoriaId = v),
                      ),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () async {
                          await gastosVm.agregarGasto(
                            monto: double.parse(_montoCtrl.text),
                            descripcion: _descCtrl.text,
                            categoriaId: categoriaId!,
                            tipo: 2,
                          );
                          Navigator.pop(context);
                        },
                        child: const Text('Guardar'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

