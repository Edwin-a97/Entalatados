import 'package:flutter/material.dart';
import '../services/session_service.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final usuario = SessionService.usuarioActual;
    final nombre = usuario != null ? usuario['nombre'] : "Usuario";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Enlatados MG"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.pushNamed(context, "/perfil"),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              SessionService.logout();
              Navigator.pushReplacementNamed(context, "/");
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            decoration: const BoxDecoration(
              color: Color(0xFF1E3A34),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Panel principal",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 6),
                Text(
                  "Hola, $nombre 👋",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Gestiona clientes, pedidos, almacén y reportes.",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              children: [
                _menuItem(context, Icons.people_alt_outlined, "Clientes", "/clientes"),
                _menuItem(context, Icons.local_shipping_outlined, "Pedidos", "/pedidos"),
                _menuItem(context, Icons.badge_outlined, "Repartidores", "/repartidores"),
                _menuItem(context, Icons.directions_car_outlined, "Vehículos", "/vehiculos"),
                _menuItem(context, Icons.inventory_2_outlined, "Almacén", "/almacen"),
                _menuItem(context, Icons.bar_chart_outlined, "Reportes", "/reporte"),
                _menuItem(context, Icons.group_outlined, "Usuarios", "/usuarios"),
                _menuItem(context, Icons.upload_file_outlined, "Carga Masiva", "/cargaMasiva"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String title, String route) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () => Navigator.pushNamed(context, route),
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F0EB),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: const Color(0xFF1E3A34)),
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Abrir módulo",
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}