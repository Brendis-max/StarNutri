import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

import 'login_screen.dart';
// import 'home_tabs.dart';

// Asegúrate de importar tu pantalla de login aquí
// import 'package:tu_proyecto/login_screen.dart'; 

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // 1. Fondo con Degradado
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF9E88E), // Amarillo claro arriba
              Color(0xFFFFFFFF), // Blanco abajo
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // 2. Imagen del Logo (Personaje + Texto)
              // Asegúrate de tener esta imagen en tus assets
              Image.asset(
                'assets/splash.png', 
                height: 300, 
              ),
              
              const SizedBox(height: 20),
              
              // 3. Eslogan
              const Text(
                'Cuidando tu salud',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              
              const Spacer(),

              // 4. Botón Iniciar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // Navegación a Login
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>  LoginScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Iniciar',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}