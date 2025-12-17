import 'package:flutter/material.dart';
import 'package:_9503456/listeLivre.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final controllerLogin = TextEditingController();
  final controllerPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text("welcome to Login page"),
          TextField(
            controller: controllerLogin,
            decoration: InputDecoration(
              label: Text("LOGIN"),
              hintText: "veuillez entrer votre nom svp",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: controllerPassword,
            decoration: InputDecoration(
              label: Text("MOT DE PASSE"),
              hintText: "veuillez entrer votre mot de passe SVP",
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              if ((controllerLogin.text == "name" &&
                  controllerPassword.text == "name123")) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(builder: (context) => Listelivre()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("login ou mot de passee incorrect")),
                );
              }
            },
            child: Text("SE CONNECTER"),
          ),
        ],
      ),
    );
  }
}
