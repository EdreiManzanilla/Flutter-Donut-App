import 'package:flutter/material.dart';
import 'home_screen.dart'; // Importamos HomeScreen para poder navegar a ella

class WelcomeScreen extends StatelessWidget {
  // Definimos una ruta estática para no usar strings "mágicos"
  static const routeName = '/';

  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        // Usamos Stack para poner elementos uno encima de otro (fondo y contenido)
        fit: StackFit.expand,
        children: [
          // --- FONDO DE PANTALLA ---
          Image.asset(
            'assets/images/welcome_bg.png', 
            fit: BoxFit.cover,
          ),
          // --- CAPA OSCURA PARA MEJORAR LEGIBILIDAD ---
          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          // --- CONTENIDO PRINCIPAL (TEXTO Y BOTÓN) ---
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(flex: 2),
                  // 
                  const Text(
                    'Welcome to your favorite',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  const Text(
                    'Donut Shop',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Spacer(flex: 3),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      // Usamos pushReplacementNamed para que el usuario
                      // no pueda volver a la pantalla de bienvenida con el botón de "atrás".
                      Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
                    },
                    child: const Text(
                      'ENTER',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}