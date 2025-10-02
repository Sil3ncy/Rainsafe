import 'package:flutter/material.dart';
import 'package:rainsafe/screens/auth_screen.dart';
import '../theme/app_colors.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {

  // Não sei ainda onde seria a implementação, mas implementar
  //  um modelo para as notificações que aparecem na lista
  // class Notification

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nome da página
      appBar: AppBar(
        title: Text("Notificações"),
      ),

      // Aqui seria um body com as notificações


    );
  }

}