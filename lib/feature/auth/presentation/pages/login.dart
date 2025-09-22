import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        padding: EdgeInsets.all(20),
        alignment: Alignment.center,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                // crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Connexion",
                    style: TextStyle(color: Colors.black, fontSize: 25),
                  ),
                  Icon(Icons.home, size: 200, color: Colors.blue),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      minimumSize: Size(300, 50),
                    ),
                    onPressed: () {
                      // context.read<AuthBloc>().add(
                      //   AuthGoogleSignInRequested(),
                      // );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.login),
                        SizedBox(width: 10),
                        Text(
                          "Continuer avec Google",
                          style: TextStyle(color: Colors.black),
                        ),
                      ],
                    ),
                  ),

                  Padding(padding: EdgeInsets.all(20), child: Text("OU")),
                  Container(
                    color: Colors.white,
                    child: TextFormField(decoration: InputDecoration()),
                  ),
                  SizedBox(height: 20),
                  Container(
                    color: Colors.white,
                    child: TextFormField(decoration: InputDecoration()),
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [SizedBox(), Text("Mot de passe oublie?")],
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 50),
                      child: Text("Valider"),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Pas encore de compte? S'inscrire",
                      style: TextStyle(color: Colors.black, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
