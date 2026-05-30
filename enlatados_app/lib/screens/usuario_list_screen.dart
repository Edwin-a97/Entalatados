import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/app_empty_state.dart';

class UsuarioListScreen extends StatefulWidget {
  const UsuarioListScreen({super.key});

  @override
  State<UsuarioListScreen> createState() => _UsuarioListScreenState();
}

class _UsuarioListScreenState extends State<UsuarioListScreen> {
  List usuarios = [];
  bool loading = true;
  String error = "";

  @override
  void initState() {
    super.initState();
    cargarUsuarios();
  }

  void cargarUsuarios() async {
    setState(() {
      loading = true;
      error = "";
    });

    try {
      final data = await ApiService.getUsuarios();
      setState(() {
        usuarios = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
        error = "No se pudieron cargar los usuarios";
      });
    }
  }

  void irACrear() async {
    final result = await Navigator.pushNamed(context, "/crearUsuario");

    if (result == true) {
      cargarUsuarios();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuario creado correctamente")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Usuarios"),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
          ? Center(child: Text(error))
          : usuarios.isEmpty
          ? const AppEmptyState(
        icon: Icons.person_outline,
        title: "No hay usuarios",
        subtitle: "Crea usuarios para iniciar sesión en el sistema.",
      )
          : ListView.builder(
        padding: const EdgeInsets.only(top: 8, bottom: 80),
        itemCount: usuarios.length,
        itemBuilder: (context, i) {
          final u = usuarios[i];

          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${u['nombre']} ${u['apellido']}",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text("ID: ${u['id']}"),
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