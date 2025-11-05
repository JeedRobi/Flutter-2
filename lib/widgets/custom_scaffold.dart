// lib/widgets/custom_scaffold.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cocina_facil/routes/rutas.dart';

class CustomScaffold extends StatefulWidget {
  final Widget body; // Contenido del cuerpo.
  final bool showBackButton; // Mostrar botón de volver.
  final Widget? floatingActionButton; // Botón flotante opcional.

  const CustomScaffold({
    super.key,
    required this.body,
    this.showBackButton = true,
    this.floatingActionButton,
  });

  @override
  State<CustomScaffold> createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold> {
  bool filtroActivo = false; // Estado del botón de filtro

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: widget.showBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => context.go('/'),
                tooltip: 'Volver',
              )
            : null,
        title: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            'assets/images/logo.png',
            height: 40,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.restaurant_menu,
                color: Colors.white,
                size: 40),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange[700],
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange[700]!, Colors.orange[500]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        actions: [
          if (GoRouterState.of(context).uri.path == '/')
            IconButton(
              icon: Icon(
                Icons.star,
                color: filtroActivo ? Colors.yellow[500] : Colors.black,
                size: 32,
              ),
              onPressed: () {
                setState(() {
                  filtroActivo = !filtroActivo; // Alterna el estado
                });
              },
              tooltip: filtroActivo ? 'Filtro activado' : 'Filtro desactivado',
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange[100]!, Colors.white],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: widget.body,
        ),
      ),
      floatingActionButton: widget.floatingActionButton,
    );
  }
}
