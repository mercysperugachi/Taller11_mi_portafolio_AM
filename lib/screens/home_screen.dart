import 'package:flutter/material.dart';
import '../widgets/proyecto_card_mini.dart';
import '../widgets/proyecto_card.dart'; // <-- Importa tu tarjeta de detalle

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Mi Portafolio'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mis Proyectos',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[800],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, 
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85, 
                children: [
                  ProyectoCardMini(
                    titulo: 'Proyecto 1', 
                    icono: Icons.web,
                    // <-- Conexión agregada aquí
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Scaffold(
                            appBar: AppBar(title: const Text('Detalle')),
                            body: const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: ProyectoCard( // <-- Llama a tu widget original
                                titulo: 'Proyecto 1',
                                descripcion: 'Descripción del proyecto web.',
                                tecnologias: 'Flutter . Firebase',
                                estado: 'Completado',
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  ProyectoCardMini(
                    titulo: 'Proyecto 2', 
                    icono: Icons.phone_android,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Scaffold(
                            appBar: AppBar(title: const Text('Detalle')),
                            body: const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: ProyectoCard(
                                titulo: 'Proyecto 2',
                                descripcion: 'Descripción de la app móvil.',
                                tecnologias: 'React Native',
                                estado: 'En desarrollo',
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  ProyectoCardMini(
                    titulo: 'Proyecto 3', 
                    icono: Icons.shopping_cart,
                    onTap: () {
                      // Replica el mismo bloque Navigator.push para el 3
                    },
                  ),
                  ProyectoCardMini(
                    titulo: 'Proyecto 4', 
                    icono: Icons.games,
                    onTap: () {
                      // Replica el mismo bloque Navigator.push para el 4
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}