import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../services/api_service.dart';

class CargaMasivaScreen extends StatefulWidget {
  const CargaMasivaScreen({super.key});

  @override
  State<CargaMasivaScreen> createState() => _CargaMasivaScreenState();
}

class _CargaMasivaScreenState extends State<CargaMasivaScreen> {

  bool loading = false;

  String mensaje = "";

  final cantidadCtrl = TextEditingController();

  Future<void> seleccionarYCargar(String tipo) async {

    try {

      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv'],
        withData: true,
      );

      if (result == null) return;

      setState(() {
        loading = true;
        mensaje = "Cargando archivo...";
      });

      String respuesta = "";

      // WEB
      if (kIsWeb) {

        Uint8List bytes = result.files.single.bytes!;

        respuesta = await ApiService.cargarCsvWeb(
          tipo,
          bytes,
          result.files.single.name,
        );

      } else {

        // ANDROID / WINDOWS
        File archivo = File(result.files.single.path!);

        respuesta = await ApiService.cargarCsv(
          tipo,
          archivo,
        );
      }

      setState(() {
        loading = false;
        mensaje = respuesta;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(respuesta)),
      );

    } catch (e) {

      setState(() {
        loading = false;
        mensaje = "Error: $e";
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error al cargar CSV")),
      );
    }
  }

  Future<void> cargarAlmacen() async {

    if (cantidadCtrl.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ingresa una cantidad"),
        ),
      );

      return;
    }

    try {

      setState(() {
        loading = true;
        mensaje = "Cargando almacén...";
      });

      final respuesta = await ApiService.cargarAlmacen(
        int.parse(cantidadCtrl.text),
      );

      setState(() {
        loading = false;
        mensaje = respuesta;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(respuesta)),
      );

      cantidadCtrl.clear();

    } catch (e) {

      setState(() {
        loading = false;
        mensaje = "Error: $e";
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error al cargar almacén"),
        ),
      );
    }
  }

  Widget botonCarga(
      String titulo,
      String tipo,
      Color color,
      IconData icon,
      ) {

    return SizedBox(
      width: double.infinity,

      child: ElevatedButton.icon(

        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),

        onPressed: loading
            ? null
            : () => seleccionarYCargar(tipo),

        icon: Icon(icon),

        label: Text(
          titulo,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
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
        title: const Text("Carga Masiva"),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(18),

        child: Card(

          elevation: 8,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(

            padding: const EdgeInsets.all(22),

            child: Column(

              children: [

                const Icon(
                  Icons.cloud_upload,
                  size: 90,
                  color: Color(0xFF1F4D3A),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Carga de Archivos CSV",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                botonCarga(
                  "Cargar Usuarios",
                  "usuarios",
                  const Color(0xFF1F4D3A),
                  Icons.people_outline,
                ),

                const SizedBox(height: 12),

                botonCarga(
                  "Cargar Clientes",
                  "clientes",
                  const Color(0xFFB7791F),
                  Icons.group_outlined,
                ),

                const SizedBox(height: 12),

                botonCarga(
                  "Cargar Repartidores",
                  "repartidores",
                  const Color(0xFF2F855A),
                  Icons.badge_outlined,
                ),

                const SizedBox(height: 12),

                botonCarga(
                  "Cargar Vehículos",
                  "vehiculos",
                  const Color(0xFF3949AB),
                  Icons.directions_car_outlined,
                ),

                const SizedBox(height: 35),

                const Divider(),

                const SizedBox(height: 20),

                const Align(
                  alignment: Alignment.centerLeft,

                  child: Text(
                    "Carga de Almacén",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                TextField(

                  controller: cantidadCtrl,

                  keyboardType: TextInputType.number,

                  decoration: InputDecoration(

                    labelText: "Cantidad de cajas",

                    prefixIcon: const Icon(Icons.inventory_2),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton.icon(

                    onPressed: loading
                        ? null
                        : cargarAlmacen,

                    icon: const Icon(Icons.add_box),

                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text(
                        "Cargar Almacén",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                if (loading)
                  const CircularProgressIndicator(),

                if (mensaje.isNotEmpty) ...[

                  const SizedBox(height: 18),

                  Container(

                    width: double.infinity,

                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: const Color(0xFFD7E8DE),
                      borderRadius: BorderRadius.circular(14),
                    ),

                    child: Text(
                      mensaje,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}