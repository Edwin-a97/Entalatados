import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_primary_button.dart';

class CrearVehiculoScreen extends StatefulWidget {
  const CrearVehiculoScreen({super.key});

  @override
  State<CrearVehiculoScreen> createState() => _CrearVehiculoScreenState();
}

class _CrearVehiculoScreenState extends State<CrearVehiculoScreen> {
  final placaCtrl = TextEditingController();
  final marcaCtrl = TextEditingController();
  final modeloCtrl = TextEditingController();
  final colorCtrl = TextEditingController();
  final anioCtrl = TextEditingController();

  bool loading = false;

  void guardar() async {
    if (placaCtrl.text.isEmpty ||
        marcaCtrl.text.isEmpty ||
        modeloCtrl.text.isEmpty ||
        colorCtrl.text.isEmpty ||
        anioCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Completa todos los campos")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      await ApiService.crearVehiculo(
        placaCtrl.text,
        marcaCtrl.text,
        modeloCtrl.text,
        colorCtrl.text,
        int.parse(anioCtrl.text),
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al crear vehículo: $e")),
      );
    }
  }

  @override
  void dispose() {
    placaCtrl.dispose();
    marcaCtrl.dispose();
    modeloCtrl.dispose();
    colorCtrl.dispose();
    anioCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Crear Vehículo"),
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
                    "Completa la información del vehículo",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: placaCtrl,
                  decoration: const InputDecoration(labelText: "Placa"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: marcaCtrl,
                  decoration: const InputDecoration(labelText: "Marca"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: modeloCtrl,
                  decoration: const InputDecoration(labelText: "Modelo"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: colorCtrl,
                  decoration: const InputDecoration(labelText: "Color"),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: anioCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Año"),
                ),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  text: "Guardar vehículo",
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