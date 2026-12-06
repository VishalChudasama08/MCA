import 'dart:convert';

import 'package:demo1/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

  Future<void> registerController() async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost:8080/api/register"),
        headers: {"Content-type": "application/json"},
        body: jsonEncode({
          "name": name.text.trim(),
          "email": email.text.trim(),
          "username": username.text.trim(),
          "password": password.text.trim()
        })
      );

      final data = jsonDecode(response.body);
      if(data['success'] == true) {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Register Successful"), backgroundColor: Colors.green,)
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Registration Failed"), backgroundColor: Colors.red,)
        );
      }

    } catch (e) {
      print(e);
    }
    
  }

  void login(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Registration"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 40,
              child: Text("Registration form", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            ),
            SizedBox(
              height: 60,
              width: 400,
              child: TextField(
                controller: name,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.drive_file_rename_outline),
                  border: OutlineInputBorder(),
                  label: Text("Enter your name")
                ),
              ),
            ),
            SizedBox(
              height: 60,
              width: 400,
              child: TextField(
                controller: email,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.mail),
                  border: OutlineInputBorder(),
                  label: Text("Enter your email")
                ),
              ),
            ),
            SizedBox(
              height: 60,
              width: 400,
              child: TextField(
                controller: username,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.alternate_email),
                  border: OutlineInputBorder(),
                  label: Text("Enter your username")
                ),
              ),
            ),
            SizedBox(
              height: 60,
              width: 400,
              child: TextField(
                controller: password,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  label: Text("Enter strong password"),
                  border: OutlineInputBorder()
                ),
              ),
            ),
            SizedBox(
              height: 30,
              width: 300,
              child: ElevatedButton(onPressed: registerController, child: Text("Register")),
            ),
            SizedBox(height: 20,),
            Text("you already have account ? "),
            TextButton(onPressed: login, child: Text("Click Me"))
          ],
        ),
      ),
    );
  }
}