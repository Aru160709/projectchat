import 'package:flutter/material.dart';
import 'package:projectchat/auth/auth_service.dart';
import 'package:projectchat/components/id_textfield.dart';
import 'package:projectchat/components/tombol/tombol.dart' show Tombol;

class LoginPage extends StatelessWidget {
  final void Function()? onTap;

  LoginPage({super.key, required this.onTap});

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _pwController =
      TextEditingController();

// Metode login
void login(BuildContext context) async {

  // auth service
  final authService = AuthService();

  // try login
  try {
    await authService.signInWithEmailPassword(
      _emailController.text,
      _pwController.text,
    );
  }

  // catch errors
  catch (e) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(e.toString()),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Icon(
              Icons.message,
              size: 60,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 50),

            // pesan awal
            Text(
              "Selamat datang kembali!",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25,),

            IdTextField(
              hintText: "Email",
              obscureText: false,
              controller: _emailController,
            ),

            const SizedBox(height: 10),

            IdTextField(
              hintText: "Password",
              obscureText: true,
              controller: _pwController,
            ),

            const SizedBox(height: 25),

            Tombol(
            text: "Login", 
            onTap: () => login(context),
            ),

            GestureDetector(
              onTap: onTap,
              child: Text(
                "Daftar Sekarang",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
