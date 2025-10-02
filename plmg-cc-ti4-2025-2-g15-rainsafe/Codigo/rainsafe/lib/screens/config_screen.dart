import 'package:flutter/material.dart';
import 'about_screen.dart';

class ConfigScreen extends StatefulWidget {
  const ConfigScreen({Key? key}) : super(key: key);

  @override
  State<ConfigScreen> createState() => _ConfigScreen();
}

class _ConfigScreen extends State<ConfigScreen> {
  bool _switchTheme = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            appBar: AppBar(
              title: const Text('configurações'),
              backgroundColor: Colors.amberAccent,
            ),
            body: Center(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Habilitar modo escuro'),
                    value: _switchTheme,
                    onChanged: (bool newValue){
                      setState(() {
                        _switchTheme = newValue;
                      });
                    },
                  ),
                  
                  ElevatedButton(
                    onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AboutScreen()),
                      );
                    },
                    child: Text('sobre'),
                  )
                ],
              ),
            )
        )
    );
  }
}
