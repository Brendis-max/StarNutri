import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'profile_selection_page.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final auth = AuthService();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 320,
                child: Image.asset('assets/splash.png', fit: BoxFit.cover),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                child: Column(
                  children: [
                    const Text("Crea tu cuenta", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 25),
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(hintText: "Email", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                      validator: (v) => v!.contains('@') ? null : "Email inválido",
                    ),
                    const SizedBox(height: 15),
                    TextFormField(
                      controller: passController,
                      obscureText: true,
                      decoration: InputDecoration(hintText: "Contraseña (min. 6)", border: OutlineInputBorder(borderRadius: BorderRadius.circular(15))),
                      validator: (v) => v!.length < 6 ? "Demasiado corta" : null,
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity, height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.black, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                        onPressed: isLoading ? null : () async {
                          if (formKey.currentState!.validate()) {
                            setState(() => isLoading = true);
                            try {
                              await auth.registerWithEmail(emailController.text, passController.text);
                              // Navegación directa a selección de perfil
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => ProfileSelectionPage()),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
                            } finally {
                              setState(() => isLoading = false);
                            }
                          }
                        },
                        child: isLoading 
                          ? const CircularProgressIndicator(color: Colors.white) 
                          : const Text("Registrarse", style: TextStyle(color: Colors.white, fontSize: 17)),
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