import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:task/Bottom.dart';
import 'package:task/Signup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

  final _keys=GlobalKey<FormState>();

  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  Future<void>Log() async
  {
    try
        {
          await FirebaseAuth.instance.signInWithEmailAndPassword(
              email: email.text,
              password: password.text);
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottom()));

        }
        catch(e)
        {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e")));
        }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Center(child: Text("Login")),
      ),
      body: Form(
        key: _keys,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                validator: (input)
                {
                  if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                  {
                    return "pls give a valid email";
                  }
                  return null;
                },
                controller: email,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter your email",
                  labelText: "Email",
                  prefixIcon: Icon(Icons.mail),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: password,
                validator: (input)
                {
                  if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(input!))
                  {
                    return "please enter the valid password";
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter your password",
                  labelText: "Password",
                  prefixIcon: Icon(Icons.password)
                ),
              ),
            ),
            ElevatedButton(onPressed: ()
            {
              if(_keys.currentState!.validate())
              {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Logging in")));

              }
              Log();

            }, child: Text("Login")),
            ElevatedButton(onPressed: ()

            {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));
            }, child: Text("Signup"))
          ],
        ),
      ),
    );
  }
}
