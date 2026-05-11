import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:setuone/firebase_functions/authentication_functions.dart';
import 'dart:io';

import 'package:setuone/pages/signin.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {

  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  File? _profileImage;
  ImagePicker _imagePicker = ImagePicker();

  void trySignUp(BuildContext context)
  {
    if(_profileImage == null)
    {
      showSnackbar(
        "Provide a valid profile image" ,
        Colors.red ,
        context ,
      );
    }
    final isValid = _formKey.currentState!.validate();
    if(isValid)
    {
      signUp(_profileImage! , _username.text.trim() , _email.text.trim() , _password.text.trim() , context);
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
          padding: EdgeInsets.only(
            right: 16.0 ,
            left: 16.0 ,
            top: 96.0 ,
          ) ,
          child: Form(
            key: _formKey ,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Sign Up" ,
                  style: TextStyle(
                    fontSize: 50 ,
                    fontWeight: FontWeight.bold
                  ),
                ) ,

                SizedBox(
                  height: 20,
                ) ,

                GestureDetector(
                  onTap: () async
                  {
                    final XFile? _photo = await _imagePicker.pickImage(
                        source: ImageSource.gallery
                    );
                    if(_photo != null)
                    {
                      setState(() {
                        _profileImage = File(_photo!.path);
                      });
                    }
                  },
                  child: CircleAvatar(
                    radius: 50 ,
                    child: _profileImage == null ? Image.asset('assets/images/profile.png') : null ,
                    backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null ,
                  ),
                ) ,

                SizedBox(
                  height: 20,
                ) ,

                TextFormField(
                  controller: _username,
                  validator: (value)
                  {
                    if(_username.text.isEmpty)
                    {
                      return 'Enter a valid Username';
                    }
                    else
                    {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Username" ,
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10) ,
                      borderSide: BorderSide(
                        color: Colors.deepOrange ,
                      )
                    ) ,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.black45 ,
                        )
                    ) ,
                  ),
                ) ,

                SizedBox(
                  height: 10,
                ) ,

                TextFormField(
                  controller: _email ,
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
                    hintText: "Email" ,
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.deepOrange ,
                        )
                    ) ,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.black45 ,
                        )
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
                    if(value.toString().length < 6)
                    {
                      return 'Password length should be 6';
                    }
                    else
                    {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Password" ,
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.deepOrange ,
                        )
                    ) ,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.black45 ,
                        )
                    ) ,
                  ),
                ) ,

                SizedBox(
                  height: 10,
                ) ,

                TextFormField(
                  obscureText: true,
                  validator: (value)
                  {
                    if(value.toString() != _password.text)
                    {
                      return 'Password and Confirm  password mismatches';
                    }
                    else
                    {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    hintText: "Confirm Password" ,
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.deepOrange ,
                        )
                    ) ,
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10) ,
                        borderSide: BorderSide(
                          color: Colors.black45 ,
                        )
                    ) ,
                  ),
                ) ,

                SizedBox(
                  height: 20,
                ) ,

                ElevatedButton(
                  onPressed: ()
                  {
                    trySignUp(context);
                  },
                  child: Text(
                    "SIGN UP" ,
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
                        builder: (context) => SignIn()
                      ) ,
                      (route) => false ,
                    );
                  },
                  child: Text(
                      "ALready have an  account ? Sign In"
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
