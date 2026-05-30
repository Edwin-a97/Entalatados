import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_primary_button.dart';

class CrearRepartidorScreen extends StatefulWidget {
  const CrearRepartidorScreen({super.key});

  @override
  State<CrearRepartidorScreen> createState() => _CrearRepartidorScreenState();
}

class _CrearRepartidorScreenState extends State<CrearRepartidorScreen> {
  final cuiCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final apellidoCtrl = TextEditingController();
  final licenciaCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();

  bool loading = false;

  void guardar() async {
    if (cuiCtrl.text.isEmpty ||
        nombreCtrl.text.isEmpty ||
        apellidoCtrl.text.isEmpty ||
        licenciaCtrl.text.isEmpty ||
        telefonoCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      await ApiService.crearRepartidor(
        int.parse(cuiCtrl.text),
        nombreCtrl.text,
        apellidoCtrl.text,
        licenciaCtrl.text,
        telefonoCtrl.text,
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al crear repartidor: $e")),
      );
    }
  }

  @override
  void dispose() {
    cuiCtrl.dispose();
    nombreCtrl.dispose();
    apellidoCtrl.dispose();
    licenciaCtrl.dispose();
    telefonoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crear Repartidor"),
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
                    "Completa la información del repartidor",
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
                  controller: licenciaCtrl,
                  decoration: const InputDecoration(labelText: "Licencia"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: telefonoCtrl,
                  decoration: const InputDecoration(labelText: "Teléfono"),
                ),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  text: "Guardar repartidor",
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