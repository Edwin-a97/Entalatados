import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_empty_state.dart';

class RepartidorListScreen extends StatefulWidget {
  const RepartidorListScreen({super.key});

  @override
  State<RepartidorListScreen> createState() => _RepartidorListScreenState();
}

class _RepartidorListScreenState extends State<RepartidorListScreen> {
  List repartidores = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    cargarRepartidores();
  }

  void cargarRepartidores() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      final data = await ApiService.getRepartidores();
      setState(() {
        repartidores = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = "No se pudieron cargar los repartidores";
      });
    }
  }

  void eliminar(int cui) async {
    try {
      await ApiService.eliminarRepartidor(cui);
      cargarRepartidores();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Repartidor eliminado")),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al eliminar repartidor: $e")),
      );
    }
  }

  void irACrear() async {
    final result = await Navigator.pushNamed(context, "/crearRepartidor");

    if (result == true) {
      cargarRepartidores();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Repartidor creado correctamente")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Repartidores"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
          ? Center(child: Text(error))
          : repartidores.isEmpty
          ? const AppEmptyState(
        icon: Icons.badge_outlined,
        title: "No hay repartidores",
        subtitle: "Agrega repartidores para asignarlos a pedidos.",
      )
          : ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 80),
        itemCount: repartidores.length,
        itemBuilder: (context, i) {
          final r = repartidores[i];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${r['nombre']} ${r['apellido']}",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("CUI: ${r['cui']}"),
                  Text("Licencia: ${r['licencia']}"),
                  Text("Teléfono: ${r['telefono']}"),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => eliminar(r['cui']),
                          icon: const Icon(Icons.delete_outline),
                          label: const Text("Eliminar"),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: irACrear,
        child: const Icon(Icons.add),
      ),
    );
  }
}