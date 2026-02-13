import 'package:flutter/material.dart';

void main() => runApp(const AppPerfumeria());

class AppPerfumeria extends StatelessWidget {
  const AppPerfumeria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "AppPerfumeria",
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 0, 0, 0), // Fondo neutro minimalista
        useMaterial3: true,
      ),
      home: const Perfume(),
    );
  }
}

class Perfume extends StatelessWidget {
  const Perfume({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Encabezado con título centrado y estilo minimalista
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {},
        ),
        title: Text(
          'PERFUMERIA R',
          style: TextStyle(
            color: const Color.fromARGB(255, 255, 250, 250),
            fontSize: 18,
            fontWeight: FontWeight.w300,
            letterSpacing: 4.0, // Espaciado elegante
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          children: [
            // --- PRIMERA FILA ---
            Expanded(
              child: Row(
                children: [
                  _buildPerfumeCard(
                    label: "Pink",
                    color: const Color(0xFFFFE5EC),
                    textColor: const Color(0xFFD05678),
                  ),
                  const SizedBox(width: 20),
                  _buildPerfumeCard(
                    label: "Yellow",
                    color: const Color(0xFFFFF4CC),
                    textColor: const Color(0xFFB08C00),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // --- SEGUNDA FILA ---
            Expanded(
              child: Row(
                children: [
                  _buildPerfumeCard(
                    label: "Red",
                    color: const Color(0xFFFFD6D6),
                    textColor: const Color(0xFFA34040),
                  ),
                  const SizedBox(width: 20),
                  _buildPerfumeCard(
                    label: "Blue",
                    color: const Color(0xFFE0F2FE),
                    textColor: const Color(0xFF4070A3),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // --- TERCERA FILA ---
            Expanded(
              child: Row(
                children: [
                  _buildPerfumeCard(
                    label: "Green",
                    color: const Color(0xFFE2F3E5),
                    textColor: const Color(0xFF408040),
                  ),
                  const SizedBox(width: 20),
                  _buildPerfumeCard(
                    label: "Purple",
                    color: const Color(0xFFEDE7F6),
                    textColor: const Color(0xFF5E35B1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10), // Espacio final estético
          ],
        ),
      ),
    );
  }

  // Widget reutilizable para mantener la estructura limpia
  Widget _buildPerfumeCard({
    required String label,
    required Color color,
    required Color textColor,
  }) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25.0), // Bordes más suaves
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}