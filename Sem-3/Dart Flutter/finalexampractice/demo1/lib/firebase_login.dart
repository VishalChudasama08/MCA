import 'package:demo1/home_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'firebase_register.dart';

class FirebaseLogin extends StatefulWidget{
  const FirebaseLogin({super.key});

  @override
  State<FirebaseLogin> createState() => _FirebaseLoginState();
}

class _FirebaseLoginState extends State<FirebaseLogin> {

  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

  void firebaseLogin(){
    String email = username.text.trim();
    String pass = password.text.trim();

    firebaseLoginController(email, pass);

  }

  Future<void> firebaseLoginController(String email, String pass) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: pass,
      );
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Successful"), backgroundColor: Colors.green,),
      );
    } on FirebaseAuthException catch(e) {
      String message;

      if (e.code == "invalid-email") {
        message = "Email is wrong";
      } else if (e.code == "wrong-password") {
        message = "Password is wrong";
      } else {
        message = "Login Failed";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error!! $message"), backgroundColor: Colors.red,)
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login failed."), backgroundColor: Colors.red,),
      );
      print(e);
    }
  }

  void register() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => FirebaseRegister()));
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login by Firebase"), backgroundColor: Colors.blue,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
              child:
              Text("Login Form", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30)),
            ),
            SizedBox(
              height: 70,
              width: 400,
              child: TextField(
                controller: username,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.alternate_email),
                    label: Text("Enter username"),
                    border: OutlineInputBorder()
                ),
              ),
            ),

            SizedBox(
              height: 70,
              width: 400,
              child: TextField(
                controller: password,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    label: Text("Enter password"),
                    border: OutlineInputBorder()
                ),
              ),
            ),

            SizedBox(
              height: 30,
              width: 300,
              child: ElevatedButton(onPressed: firebaseLogin, child: Text("Login")),
            ),

            SizedBox(
              height: 20,
            ),
            Text("create account "),
            TextButton(
                onPressed: register,
                child: Text("Click Me")
            ),

          ],
        ),
      ),
    );
  }
}