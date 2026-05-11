import 'package:flutter/material.dart';
import 'package:setuone/firebase_functions/authentication_functions.dart';
import 'package:setuone/pages/signup.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {

  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  void trySignIn(BuildContext context)
  {
    final isValid = _formKey.currentState!.validate();
    if(isValid)
    {
      signIn(_email.text.trim() , _password.text.trim() , context);
    }
    else
    {
      print('Error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            right: 16.0 ,
            left: 16.0 ,
            top: 240.0 ,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sign In" ,
                  style: TextStyle(
                      fontSize: 40 ,
                      fontWeight: FontWeight.bold
                  ),
                ) ,

                SizedBox(
                  height: 20,
                ) ,

                TextFormField(
                  controller: _email,
                  validator: (value)
                  {
                    if(_email.text.isEmpty)
                    {
                      return 'Enter a valid Email';
                    }
                    else
                    {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Email",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.deepOrange ,
                      ) ,
                    ) ,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.black45 ,
                      ) ,
                    ) ,
                  ),
                ) ,

                SizedBox(
                  height: 10,
                ) ,

                TextFormField(
                  controller: _password,
                  obscureText: true,
                  validator: (value)
                  {
                    if(_password.text.isEmpty)
                    {
                      return 'Enter a valid Password';
                    }
                    else
                    {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Password",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.deepOrange ,
                      ) ,
                    ) ,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        color: Colors.black45 ,
                      ) ,
                    ) ,
                  ),
                ) ,

                SizedBox(
                  height: 20,
                ) ,

                ElevatedButton(
                  onPressed: ()
                  {
                    trySignIn(context);
                  },
                  child: Text(
                    "SIGN IN" ,
                    style: TextStyle(
                      fontSize: 25 ,
                    ),
                  ),
                ) ,

                SizedBox(
                  height: 10,
                ) ,

                TextButton(
                  onPressed: ()
                  {
                    Navigator.pushAndRemoveUntil(
                      context ,
                      MaterialPageRoute(
                        builder: (context) => SignUp() ,
                      ) ,
                      (route) => false ,
                    );
                  },
                  child: Text(
                    "Don't have an account ? Sign Up"
                  ),
                ) ,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
