import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_empty_state.dart';

class VehiculoListScreen extends StatefulWidget {
  const VehiculoListScreen({super.key});

  @override
  State<VehiculoListScreen> createState() => _VehiculoListScreenState();
}

class _VehiculoListScreenState extends State<VehiculoListScreen> {
  List vehiculos = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    cargarVehiculos();
  }

  void cargarVehiculos() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      final data = await ApiService.getVehiculos();
      setState(() {
        vehiculos = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = "No se pudieron cargar los vehículos";
      });
    }
  }

  void eliminar(String placa) async {
    try {
      await ApiService.eliminarVehiculo(placa);
      cargarVehiculos();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vehículo eliminado")),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al eliminar vehículo: $e")),
      );
    }
  }

  void irACrear() async {
    final result = await Navigator.pushNamed(context, "/crearVehiculo");

    if (result == true) {
      cargarVehiculos();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vehículo creado correctamente")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vehículos"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
          ? Center(child: Text(error))
          : vehiculos.isEmpty
          ? const AppEmptyState(
        icon: Icons.directions_car_outlined,
        title: "No hay vehículos",
        subtitle: "Agrega vehículos para asignarlos a pedidos.",
      )
          : ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 80),
        itemCount: vehiculos.length,
        itemBuilder: (context, i) {
          final v = vehiculos[i];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${v['marca']} ${v['modelo']}",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("Placa: ${v['placa']}"),
                  Text("Color: ${v['color']}"),
                  Text("Año: ${v['anio']}"),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => eliminar(v['placa']),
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