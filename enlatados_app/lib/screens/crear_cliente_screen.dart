import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_primary_button.dart';

class CrearClienteScreen extends StatefulWidget {
  const CrearClienteScreen({super.key});

  @override
  State<CrearClienteScreen> createState() => _CrearClienteScreenState();
}

class _CrearClienteScreenState extends State<CrearClienteScreen> {
  final cuiCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final apellidoCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();

  bool loading = false;

  void guardar() async {
    if (cuiCtrl.text.isEmpty ||
        nombreCtrl.text.isEmpty ||
        apellidoCtrl.text.isEmpty ||
        telefonoCtrl.text.isEmpty ||
        direccionCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      await ApiService.crearCliente(
        int.parse(cuiCtrl.text),
        nombreCtrl.text,
        apellidoCtrl.text,
        telefonoCtrl.text,
        direccionCtrl.text,
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al crear cliente: $e")),
      );
    }
  }

  @override
  void dispose() {
    cuiCtrl.dispose();
    nombreCtrl.dispose();
    apellidoCtrl.dispose();
    telefonoCtrl.dispose();
    direccionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crear Cliente"),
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
                    "Completa la información del cliente",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: cuiCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "CUI"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nombreCtrl,
                  decoration: const InputDecoration(labelText: "Nombre"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: apellidoCtrl,
                  decoration: const InputDecoration(labelText: "Apellido"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: telefonoCtrl,
                  decoration: const InputDecoration(labelText: "Teléfono"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: direccionCtrl,
                  decoration: const InputDecoration(labelText: "Dirección"),
                ),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  text: "Guardar cliente",
                  onPressed: guardar,
                  loading: loading,
                  icon: Icons.save_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}