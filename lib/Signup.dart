import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:task/Bottom.dart';
import 'package:task/Home.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  final _key=GlobalKey<FormState>();

  bool pass=false;

  bool visi=true;

  passwor()
  {
    setState(() {
      if(email.text.isNotEmpty && password.text.isNotEmpty)
      {
        pass=true;
      }
      else
        {
          pass=false;
        }
    });
  }

  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  Future<void>signup() async
  {
    try
        {
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: email.text, password: password.text);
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

      body: Center(
        child: Container(
          height: 300,
          width: 400,
          child: Form(
            key: _key,
              child: Column(
                children: [
                  Text("Signup",style: TextStyle(fontSize: 18),),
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
                      onChanged: (i)
                      {
                        passwor();
                      },
                      validator: (input)
                      {
                        if(!RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(input!))
                        {
                          return "please enter the valid password";
                        }
                      },
                      obscureText: visi,
                      decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: "Enter your password",
                          labelText: "Password",
                          prefixIcon: Icon(Icons.password),
                        suffixIcon: IconButton(onPressed: ()
                        {
                          setState(() {
                            visi=!visi;
                          });
                        }, icon: Icon(Icons.remove_red_eye))
                      ),
                    ),
                  ),
                  Visibility(
                    visible: pass,
                    child: ElevatedButton(onPressed: ()
                    {
                      if(_key.currentState!.validate())
                      {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Ok valid")));
                      }
                      signup();
                    }, child: Text("Sigup")),
                  )
                ],
              )),
        ),
      ),
    );
  }
}
