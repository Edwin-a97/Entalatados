import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_empty_state.dart';

class ClienteListScreen extends StatefulWidget {
  const ClienteListScreen({super.key});

  @override
  State<ClienteListScreen> createState() => _ClienteListScreenState();
}

class _ClienteListScreenState extends State<ClienteListScreen> {
  List clientes = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    cargarClientes();
  }

  void cargarClientes() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      final data = await ApiService.getClientes();
      setState(() {
        clientes = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = "No se pudieron cargar los clientes";
      });
    }
  }

  void eliminar(int cui) async {
    try {
      await ApiService.eliminarCliente(cui);
      cargarClientes();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cliente eliminado")),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al eliminar cliente: $e")),
      );
    }
  }

  void irACrear() async {
    final result = await Navigator.pushNamed(context, "/crearCliente");

    if (result == true) {
      cargarClientes();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cliente creado correctamente")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clientes"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
          ? Center(child: Text(error))
          : clientes.isEmpty
          ? const AppEmptyState(
        icon: Icons.people_outline,
        title: "No hay clientes",
        subtitle: "Agrega un cliente para comenzar.",
      )
          : ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 80),
        itemCount: clientes.length,
        itemBuilder: (context, i) {
          final c = clientes[i];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${c['nombre']} ${c['apellido']}",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("CUI: ${c['cui']}"),
                  Text("Teléfono: ${c['telefono']}"),
                  Text("Dirección: ${c['direccion']}"),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => eliminar(c['cui']),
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