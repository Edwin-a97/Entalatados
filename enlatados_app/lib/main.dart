import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/menu_screen.dart';
import 'screens/pedido_list_screen.dart';
import 'screens/crear_pedido_screen.dart';
import 'screens/cliente_list_screen.dart';
import 'screens/crear_cliente_screen.dart';
import 'screens/reporte_screen.dart';
import 'screens/repartidor_list_screen.dart';
import 'screens/crear_repartidor_screen.dart';
import 'screens/vehiculo_list_screen.dart';
import 'screens/crear_vehiculo_screen.dart';
import 'screens/perfil_screen.dart';
import 'screens/usuario_list_screen.dart';
import 'screens/crear_usuario_screen.dart';
import 'screens/carga_masiva_screen.dart';
import 'screens/almacen_screen.dart';
import 'theme/app_theme.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: "/",
      routes: {
        "/": (context) => LoginScreen(),
        "/menu": (context) => MenuScreen(),
        "/pedidos": (context) => const PedidoListScreen(),
        "/crearPedido": (context) => CrearPedidoScreen(),
        "/clientes": (context) => const ClienteListScreen(),
        "/crearCliente": (context) => CrearClienteScreen(),
        "/reporte": (context) => const ReporteScreen(),
        "/repartidores": (context) => RepartidorListScreen(),
        "/crearRepartidor": (context) => CrearRepartidorScreen(),
        "/vehiculos": (context) => VehiculoListScreen(),
        "/crearVehiculo": (context) => CrearVehiculoScreen(),
        "/perfil": (context) => PerfilScreen(),
        "/usuarios": (context) => UsuarioListScreen(),
        "/crearUsuario": (context) => CrearUsuarioScreen(),
        "/cargaMasiva": (context) => CargaMasivaScreen(),
        "/almacen": (context) => const AlmacenScreen(),
      },
    );

  }}