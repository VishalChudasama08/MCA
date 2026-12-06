
import 'package:demo1/firebase_login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirebaseRegister extends StatefulWidget {
  const FirebaseRegister({super.key});

  @override
  State<FirebaseRegister> createState() => _FirebaseRegisterState();
}

class _FirebaseRegisterState extends State<FirebaseRegister> {

  final TextEditingController email = TextEditingController();
  final TextEditingController pass = TextEditingController();


  void register(){
    String password = pass.text.trim();
    String gmail = email.text.trim();

    firebaseRegisterController(gmail, password);
  }

  Future<void> firebaseRegisterController(String gmail, String password) async {
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: gmail,
        password: password,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Account created for: ${credential.user?.email}"),
          backgroundColor: Colors.green,
        )
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FirebaseLogin()),
      );
    } on FirebaseAuthException catch (e) {
      // These are specific errors provided by Firebase
      if (e.code == 'weak-password') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("The password provided is too weak."),
            backgroundColor: Colors.red,
          )
        );
      } else if (e.code == 'email-already-in-use') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("The account already exists for that email."),
            backgroundColor: Colors.red,
          )
        );
      }
    } catch (e) {
      // Handles any other errors
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register by firebase"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 50,
              child: Text("Registration Form", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,)),
            ),
            SizedBox(
              height: 70,
              width: 400,
              child: TextField(
                controller: email,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.attach_email),
                  label: Text("Enter Email"),
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            SizedBox(
              height: 70,
              width: 400,
              child: TextField(
                controller: pass,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  label: Text("Create strong password"),
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            SizedBox(
              height: 30,
              width: 300,
              child: ElevatedButton(
                  onPressed: register,
                  child: Text("Register")
              ),
            )
          ],
        ),
      ),
    );
  }
}