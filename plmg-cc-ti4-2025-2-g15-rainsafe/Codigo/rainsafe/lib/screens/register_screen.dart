import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'package:rainsafe/screens/login_screen.dart';
import 'package:rainsafe/screens/home_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController passwordConfirm = TextEditingController();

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
                'Criar Conta',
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
              const SizedBox(height: 10),

              // A confirmação da senha não está implementada
              TextField(
                controller: passwordConfirm,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Confirmar Senha'),
              ),
              const SizedBox(height: 20),


              // Aqui deve ser inserida a lógica de registro
              // O comando que estava aqui originalmente ainda está
              //  em auth_screen
              ElevatedButton(
                  onPressed: () {Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen())
                  );
                  },
                  child: Text("Cadastrar-se",
                      style: TextStyle(
                          color: Colors.black
                      )
                  )
              ),

              // Levar à tela de login
              ElevatedButton(
                  onPressed: () {Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen())
                  );
                  },

                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      elevation: 0
                  ),

                  child: Text("Já possui uma conta? Entre em sua conta",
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