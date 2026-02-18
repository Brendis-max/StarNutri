import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';
import 'profile_selection_page.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService auth = AuthService();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  void goSelection() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => ProfileSelectionPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              // IMAGEN GIGANTE SIN ESPACIOS
              Container(
                width: double.infinity,
                height: 300,
                child: Image.asset('assets/splash.png', fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    const Text("Bienvenido", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 25),
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(hintText: "Email", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                      validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: passController,
                      obscureText: true,
                      decoration: InputDecoration(hintText: "Contraseña", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                      validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity, height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                        onPressed: isLoading ? null : () async {
                          if (formKey.currentState!.validate()) {
                            setState(() => isLoading = true);
                            try {
                              await auth.loginWithEmail(emailController.text, passController.text);
                              goSelection(); // Redirige a Selección de Perfil
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
                            } finally {
                              setState(() => isLoading = false);
                            }
                          }
                        },
                        child: isLoading 
                          ? const CircularProgressIndicator(color: Colors.white) 
                          : const Text("Continue", style: TextStyle(color: Colors.white, fontSize: 17)),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen())),
                      child: const Text("¿No tienes cuenta? Regístrate aquí", style: TextStyle(color: Colors.black, decoration: TextDecoration.underline)),
                    ),
                    const Text("or", style: TextStyle(color: Colors.black38)),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity, height: 55,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 218, 218, 218), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                        onPressed: () => auth.loginGoogle().then((u) => u != null ? goSelection() : null),
                        icon: const Icon(Icons.g_mobiledata, color: Colors.white, size: 40),
                        label: const Text("Continue with Google", style: TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}