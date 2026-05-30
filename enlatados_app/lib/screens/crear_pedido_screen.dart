import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_primary_button.dart';

class CrearPedidoScreen extends StatefulWidget {
  const CrearPedidoScreen({super.key});

  @override
  State<CrearPedidoScreen> createState() => _CrearPedidoScreenState();
}

class _CrearPedidoScreenState extends State<CrearPedidoScreen> {
  final cuiCtrl = TextEditingController();
  final origenCtrl = TextEditingController();
  final destinoCtrl = TextEditingController();
  final cajasCtrl = TextEditingController();

  bool loading = false;

  void crear() async {
    if (cuiCtrl.text.isEmpty ||
        origenCtrl.text.isEmpty ||
        destinoCtrl.text.isEmpty ||
        cajasCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    final cantidad = int.tryParse(cajasCtrl.text);
    if (cantidad == null || cantidad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cantidad de cajas inválida")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final mensaje = await ApiService.crearPedidoConRespuesta(
        int.parse(cuiCtrl.text),
        origenCtrl.text,
        destinoCtrl.text,
        cantidad,
      );

      if (!mounted) return;

      if (mensaje.toLowerCase().contains("creado")) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(mensaje)),
        );
        Navigator.pop(context, true);
      } else {
        setState(() => loading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(mensaje)),
        );
      }
    } catch (e) {
      setState(() => loading = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al crear pedido: $e")),
      );
    }
  }

  @override
  void dispose() {
    cuiCtrl.dispose();
    origenCtrl.dispose();
    destinoCtrl.dispose();
    cajasCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crear Pedido"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Completa la información del pedido",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: cuiCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "CUI del cliente"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: origenCtrl,
                  decoration: const InputDecoration(labelText: "Departamento de origen"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: destinoCtrl,
                  decoration: const InputDecoration(labelText: "Departamento de destino"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: cajasCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Cantidad de cajas"),
                ),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  text: "Crear pedido",
                  onPressed: crear,
                  loading: loading,
                  icon: Icons.local_shipping_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}