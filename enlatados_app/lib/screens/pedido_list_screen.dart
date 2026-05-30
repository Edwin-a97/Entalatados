import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PedidoListScreen extends StatefulWidget {
  const PedidoListScreen({super.key});

  @override
  State<PedidoListScreen> createState() => _PedidoListScreenState();
}

class _PedidoListScreenState extends State<PedidoListScreen> {
  List pedidos = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    cargarPedidos();
  }

  void cargarPedidos() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      final data = await ApiService.getPedidos();
      setState(() {
        pedidos = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = "No se pudieron cargar los pedidos";
      });
    }
  }

  void completar(int id) async {
    try {
      await ApiService.completarPedido(id);
      cargarPedidos();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pedido completado")),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al completar pedido: $e")),
      );
    }
  }

  void irACrear() async {
    final result = await Navigator.pushNamed(context, "/crearPedido");

    if (result == true) {
      cargarPedidos();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pedido creado correctamente")),
      );
    }
  }

  String textoSeguro(dynamic valor) {
    if (valor == null) return "";
    return valor.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pedidos"),
        backgroundColor: const Color(0xFF14532D),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
          ? Center(child: Text(error))
          : pedidos.isEmpty
          ? const Center(child: Text("No hay pedidos"))
          : ListView.builder(
        itemCount: pedidos.length,
        itemBuilder: (context, i) {
          final p = pedidos[i];

          final cliente = p['cliente'];
          final repartidor = p['repartidor'];
          final vehiculo = p['vehiculo'];

          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Pedido #${textoSeguro(p['id'])}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Text(
                    "Origen: ${textoSeguro(p['departamentoOrigen'])}",
                  ),
                  Text(
                    "Destino: ${textoSeguro(p['departamentoDestino'])}",
                  ),
                  Text(
                    "Fecha inicio: ${textoSeguro(p['fechaHoraInicio'])}",
                  ),

                  const SizedBox(height: 8),

                  if (cliente != null)
                    Text(
                      "Cliente: ${textoSeguro(cliente['nombre'])} ${textoSeguro(cliente['apellido'])}",
                    ),

                  if (repartidor != null)
                    Text(
                      "Repartidor: ${textoSeguro(repartidor['nombre'])} ${textoSeguro(repartidor['apellido'])}",
                    ),

                  if (vehiculo != null)
                    Text(
                      "Vehículo: ${textoSeguro(vehiculo['marca'])} ${textoSeguro(vehiculo['modelo'])} - ${textoSeguro(vehiculo['placa'])}",
                    ),

                  const SizedBox(height: 8),

                  Text(
                    "Número de cajas: ${textoSeguro(p['numeroCajas'])}",
                  ),
                  Text(
                    "Estado: ${textoSeguro(p['estado'])}",
                  ),

                  const SizedBox(height: 10),

                  if (textoSeguro(p['estado']) == "Pendiente")
                    ElevatedButton(
                      onPressed: () => completar(p['id']),
                      child: const Text("Completar pedido"),
                    ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF14532D),
        onPressed: irACrear,
        child: const Icon(Icons.add),
      ),
    );
  }
}