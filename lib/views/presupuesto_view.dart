import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/presupuesto_viewmodel.dart';
import 'agregar_presupuesto_view.dart';

class PresupuestoView extends StatelessWidget {
  const PresupuestoView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<PresupuestoViewModel>();

    if (vm.resumen == null && !vm.isLoading) {
      vm.cargarResumen(DateTime.now().month, DateTime.now().year);
    }

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Presupuesto mensual'),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AgregarPresupuestoView(),
                ),
              );

              final vm = context.read<PresupuestoViewModel>();
              final now = DateTime.now();
              vm.cargarResumen(now.month, now.year);
            },
          ),
        ],
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : vm.resumen == null
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.pie_chart_outline,
              size: 80,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Sin presupuesto configurado',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      )
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircularProgressIndicator(
                        value: vm.resumen!.porcentajeUsado / 100,
                        strokeWidth: 12,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          vm.resumen!.porcentajeUsado > 90
                              ? Colors.red
                              : vm.resumen!.porcentajeUsado > 70
                              ? Colors.orange
                              : Colors.green,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        '${vm.resumen!.porcentajeUsado.toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: vm.resumen!.porcentajeUsado > 90
                              ? Colors.red
                              : vm.resumen!.porcentajeUsado > 70
                              ? Colors.orange
                              : Colors.green,
                        ),
                      ),
                      Text(
                        'del presupuesto usado',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildInfoRow(
                        context,
                        'Gastado',
                        '\$${vm.resumen!.totalGastado.toStringAsFixed(2)}',
                        Icons.trending_down,
                        Colors.red,
                      ),
                      const Divider(height: 24),
                      _buildInfoRow(
                        context,
                        'Presupuesto',
                        '\$${vm.resumen!.presupuesto.toStringAsFixed(2)}',
                        Icons.account_balance_wallet,
                        Colors.blue,
                      ),
                      const Divider(height: 24),
                      _buildInfoRow(
                        context,
                        'Restante',
                        '\$${vm.resumen!.restante.toStringAsFixed(2)}',
                        Icons.savings,
                        Colors.green,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      BuildContext context,
      String label,
      String value,
      IconData icon,
      Color color,
      ) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
