import 'package:demo1/login_screen.dart';
import 'package:flutter/material.dart';

import 'firebase_login.dart';

class AllIsHere extends StatelessWidget{
  const AllIsHere({super.key});

  @override
  Widget build(BuildContext context) {

    void loginByMysql(){
      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
    }

    void firebaseLogin(){
      Navigator.push(context, MaterialPageRoute(builder: (context) => FirebaseLogin()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Access point"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 50,),
            ElevatedButton(
                onPressed: loginByMysql,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                ),
                child: Text("API Login MySql", style: TextStyle(color: Colors.black),)
            ),
            SizedBox(height: 20,),
            ElevatedButton(
                onPressed: firebaseLogin,
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green
                ),
                child: Text("login by Firebase", style: TextStyle(color: Colors.black),)
            )
          ],
        ),

      ),
    );

  }

}