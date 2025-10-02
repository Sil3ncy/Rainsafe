import 'package:flutter/material.dart';
import 'package:rainsafe/screens/auth_screen.dart';
import 'package:rainsafe/screens/login_screen.dart';
import 'package:rainsafe/screens/register_screen.dart';
import '../theme/app_colors.dart';


class StartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      home: Scaffold(

        // Container é desnecessário, mas vou
        //  mantê-lo para o caso de querer colocar
        //  um fundo ou coisa do tipo
        body: Container (
          width: double.infinity,

          // Distanciamento da borda
          padding: EdgeInsets.all(8),

            child: Column(

              // Alinhamento das coisas na tela
              //  para ficarem no centro
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: <Widget>[
                // Isso aqui é um substituto, mas a ideia
                //  é ter a logo do projeto aqui
                Image.asset('assets/images/LogoTemporary.png',
                            width: 200, height: 200),
                SizedBox(height: 20.0),
                Text("RainSafe",
                    style: TextStyle(
                      fontSize: 30
                      )
                    ,),
                // Levar a login ou cadastro
                SizedBox(height: 20.0),
                ElevatedButton(
                    onPressed: () { Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen())
                    );
                    },
                    child: Text("Login",
                        style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold
                        )
                    )
                ),
                SizedBox(height: 10.0),
                ElevatedButton(
                    onPressed: () { Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterScreen())
                    );
                    },
                    child: Text("Cadastrar",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold
                                  )
                                )
                )
              ],

            ),

        )

      ),

    );

  }
}