import 'dart:convert';
import 'dart:math';

import 'package:demo1/home_screen.dart';
import 'package:demo1/register.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController gmailController = TextEditingController();

  final TextEditingController passController = TextEditingController();

  void login(){
    String email = gmailController.text.trim();
    String pass = passController.text.trim();

    if(email.isEmpty || pass.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error: Please enter email and password both"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    loginController(email, pass);
  }

  Future<void> loginController(String email, String pass) async {
    try {
      final response = await http.post(
        Uri.parse("http://localhost:8080/api/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": email,
          "password": pass
        })
      );
      final data = jsonDecode(response.body);

      if(response.statusCode == 200 && data["success"]){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data['message']),
            backgroundColor: Colors.green,
          )
        );
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen()));
      } else {
        // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$data")));
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Login Fail, Check username & password and try again"),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } catch(e) {
      print(e);
    }
  }

  void register(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Login", style: TextStyle(fontSize: 30),),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.login_rounded),
              SizedBox(width: 10,),
              Text("Login Form", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,)),
            ],
          ),
          SizedBox(height: 15,),
          SizedBox(
            width: 400,
            height: 70,
            child: TextField(
              controller: gmailController,
              decoration: InputDecoration(
                  label: Text("Enter Username"),
                  prefixIcon: Icon(Icons.alternate_email),
                  border: OutlineInputBorder()
              ),
            ),
          ),
          SizedBox(
            width: 400,
            height: 70,
            child: TextField(
              controller: passController,
              decoration: InputDecoration(
                  label: Text("Enter Password"),
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder()
              ),
            ),
          ),
          SizedBox(
            width: 400,
            child:
            ElevatedButton(
              onPressed: login,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              child: Text("Login", style: TextStyle(color: Colors.black),),
            ),
          ),
          SizedBox(height: 20,),
          Text("Now have account ?"),
          TextButton(
              onPressed: register,
              child: Text("Click Me")
          )
        ],
      ),
    );
  }
}