import 'package:flutter/material.dart';
import '../services/session_service.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final usuario = SessionService.usuarioActual;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil"),
      ),
      body: usuario == null
          ? const Center(child: Text("No hay usuario logueado"))
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 34,
                  child: Icon(Icons.person_outline, size: 34),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Información del usuario",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text("ID: ${usuario['id']}"),
                const SizedBox(height: 8),
                Text("Nombre: ${usuario['nombre']}"),
                const SizedBox(height: 8),
                Text("Apellido: ${usuario['apellido']}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}