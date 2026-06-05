import 'package:flutter/material.dart';

class ProyectoCardMini extends StatelessWidget {
  final String titulo;
  final IconData icono;
  final VoidCallback onTap; // <-- 1. Agregamos esta variable

  const ProyectoCardMini({
    super.key,
    required this.titulo,
    required this.icono,
    required this.onTap, // <-- 2. La pedimos en el constructor
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector( // <-- 3. Envolvemos el Container para detectar el toque
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blue[50],
              child: Icon(icono, size: 30, color: Colors.blue[700]),
            ),
            const SizedBox(height: 12),
            Text(
              titulo,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}