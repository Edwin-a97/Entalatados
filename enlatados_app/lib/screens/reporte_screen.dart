import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ReporteScreen extends StatefulWidget {
  const ReporteScreen({super.key});

  @override
  State<ReporteScreen> createState() => _ReporteScreenState();
}

class _ReporteScreenState extends State<ReporteScreen> {
  String tipo = "clientes";

  @override
  Widget build(BuildContext context) {
    final imageUrl = ApiService.getReporteImagenUrl(tipo);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportes Graphviz"),
        backgroundColor: const Color(0xFF14532D),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField<String>(
              value: tipo,
              decoration: const InputDecoration(
                labelText: "Selecciona reporte",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: "usuarios", child: Text("Usuarios")),
                DropdownMenuItem(value: "clientes", child: Text("Clientes")),
                DropdownMenuItem(value: "repartidores", child: Text("Repartidores")),
                DropdownMenuItem(value: "vehiculos", child: Text("Vehículos")),
                DropdownMenuItem(value: "pedidos", child: Text("Pedidos")),
                DropdownMenuItem(value: "almacen", child: Text("Almacén")),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    tipo = value;
                  });
                }
              },
            ),
          ),

          Expanded(
            child: InteractiveViewer(
              child: Center(
                child: Image.network(
                  imageUrl,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const CircularProgressIndicator();
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Text("Error cargando imagen");
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}