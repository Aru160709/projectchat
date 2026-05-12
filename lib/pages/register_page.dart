import 'package:flutter/material.dart';
import 'package:projectchat/auth/auth_service.dart';
import '../components/id_textfield.dart';
import '../components/tombol/tombol.dart';

class RegisterPage extends StatelessWidget {
  final void Function()? onTap;

  RegisterPage({super.key, required this.onTap});

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _pwController =
      TextEditingController();

  final TextEditingController _confirmpwController =
      TextEditingController();

        get _pwControlller => _pwController;

  void register(BuildContext context){
    final auth = AuthService();

    if(_pwController.text == _confirmpwController.text){
      try {
        auth.signUpWithEmailPassword(
          _emailController.text, 
          _pwControlller.text);
      } catch (e) {
        showDialog(
          context: context, 
          builder: (context) => AlertDialog(
            title: Text(e.toString()),
            
          ),
        );
      }
    }
    else{
      showDialog(
        context: context, 
        builder: (context) => AlertDialog(
          title: Text("Password tidak sama"),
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
              "Mari Kita Buat Akun Barumu",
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
              controller: _pwControlller,
            ),

            const SizedBox(height: 10),

            IdTextField(
              hintText: "Konfirmasi Password",
              obscureText: true,
              controller: _confirmpwController,
            ),


            const SizedBox(height: 25),

            Tombol(
              text: "Register", 
              onTap: () => register(context),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sudah Punya Akun? ",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    "Silahkan login",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ],
            )


          ],
        ),
      ),
    );
  }    
}