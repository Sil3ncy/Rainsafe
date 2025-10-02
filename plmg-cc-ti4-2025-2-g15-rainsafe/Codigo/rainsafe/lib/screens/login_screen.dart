import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'package:rainsafe/screens/register_screen.dart';
import 'package:rainsafe/screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Adicionado Scaffold para melhor estrutura e para usar o SnackBar
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Bem Vindo',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.deepBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Senha'),
              ),
              const SizedBox(height: 20),

              // Aqui deve ser inserida a lógica de login
              // O comando que estava aqui originalmente ainda está
              //  em auth_screen
              ElevatedButton(
                  onPressed: () {Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen())
                  );
                  },
                  child: Text("Entrar",
                      style: TextStyle(
                          color: Colors.black
                      )
                  )
              ),


              // Levar à tela de registro
              ElevatedButton(
                  onPressed: () {Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterScreen())
                      );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    elevation: 0
                  ),
                  
                  child: Text("Não possui uma? Cadastre-se",
                      style: TextStyle(
                          color: Colors.lightBlueAccent
                      )
                  )

              )

            ],
          ),
        ),
      ),
    );
  }
}