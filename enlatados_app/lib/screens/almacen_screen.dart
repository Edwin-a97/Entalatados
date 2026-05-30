import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_empty_state.dart';
import '../widgets/app_primary_button.dart';

class AlmacenScreen extends StatefulWidget {
  const AlmacenScreen({super.key});

  @override
  State<AlmacenScreen> createState() => _AlmacenScreenState();
}

class _AlmacenScreenState extends State<AlmacenScreen> {
  List cajas = [];
  int total = 0;
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    cargarAlmacen();
  }

  void cargarAlmacen() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      final data = await ApiService.getAlmacen();
      final totalCajas = await ApiService.getTotalAlmacen();

      setState(() {
        cajas = data;
        total = totalCajas;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = "No se pudo cargar el almacén";
      });
    }
  }

  void irAgregarCajas() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AgregarCajasScreen()),
    );

    if (result == true) {
      cargarAlmacen();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Almacén actualizado")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Almacén"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
          ? Center(child: Text(error))
          : Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFD7E8DE),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              "Total de cajas en almacén: $total",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: cajas.isEmpty
                ? const AppEmptyState(
              icon: Icons.inventory_2_outlined,
              title: "No hay cajas en almacén",
              subtitle: "Agrega nuevas cajas para almacenarlas.",
            )
                : ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: cajas.length,
              itemBuilder: (context, i) {
                final c = cajas[i];

                return Card(
                  child: ListTile(
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2DFFF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.inventory_2_outlined),
                    ),
                    title: Text("Caja #${c['id']}"),
                    subtitle: Text(
                      "Ingreso: ${c['fechaIngreso']}",
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: irAgregarCajas,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AgregarCajasScreen extends StatefulWidget {
  const AgregarCajasScreen({super.key});

  @override
  State<AgregarCajasScreen> createState() => _AgregarCajasScreenState();
}

class _AgregarCajasScreenState extends State<AgregarCajasScreen> {
  final cantidadCtrl = TextEditingController();
  bool loading = false;

  void guardar() async {
    if (cantidadCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Ingresa una cantidad")),
      );
      return;
    }

    final cantidad = int.tryParse(cantidadCtrl.text);
    if (cantidad == null || cantidad <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Cantidad inválida")),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final mensaje = await ApiService.agregarCajasAlmacen(cantidad);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensaje)),
      );
      Navigator.pop(context, true);
    } catch (e) {
      setState(() => loading = false);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al agregar cajas: $e")),
      );
    }
  }

  @override
  void dispose() {
    cantidadCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Agregar cajas"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Añadir cajas al almacén",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: cantidadCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Cantidad de cajas",
                  ),
                ),
                const SizedBox(height: 20),
                AppPrimaryButton(
                  text: "Agregar cajas",
                  onPressed: guardar,
                  loading: loading,
                  icon: Icons.inventory_2_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}