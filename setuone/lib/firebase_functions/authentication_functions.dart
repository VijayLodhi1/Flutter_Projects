import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:setuone/firebase_functions/firestore_functions.dart';
import 'package:setuone/pages/categories.dart';
import 'package:setuone/pages/signin.dart';

void signUp(File? profileImageFile , String username , String email , String password , BuildContext context) async
{
  try {
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final String user_uid = credential.user!.uid;
    showSnackbar(
        "Signed Up Successfully" ,
        Colors.black45 ,
        context
    );
    uploadUserDataToDB(user_uid , profileImageFile , username, email);
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context ,
      MaterialPageRoute(
          builder: (context) => SignIn() ,
      ) ,
      (route) => false ,
    );
  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case 'weak-password':
        message = "Password is too weak. Use at least 6 characters.";
        break;
      case 'email-already-in-use':
        message = "An account already exists for this email.";
        break;
      case 'invalid-email':
        message = "Invalid email address.";
        break;
      case 'operation-not-allowed':
        message = "Email/password sign up is not enabled.";
        break;
      default:
        message = e.message ?? "Something went wrong.";
    }

    showSnackbar(
        message,
        Colors.red,
        context
    );
  } catch (e) {
    showSnackbar("An unexpected error occurred.", Colors.red, context);
    print(e);
  }
}

void signIn(String email , String password , BuildContext context) async
{
  try {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password
    );
    showSnackbar(
        "Signed In Successfully" ,
        Colors.black45 ,
        context
    );
    Navigator.pushAndRemoveUntil(
      context ,
      MaterialPageRoute(
        builder: (context) => Categories() ,
      ) ,
      (route) => false ,
    );
  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case 'user-not-found':
      case 'invalid-credential':
        message = "No account found. Sign up first.";
        message = "Invalid credentials";
        break;
      case 'wrong-password':
      case 'invalid-credential':
        message = "Wrong password.";
        message = "Invalid credentials";
        break;
      case 'invalid-email':
        message = "Invalid email address.";
        break;
      case 'user-disabled':
        message = "This account has been disabled.";
        break;
      case 'too-many-requests':
        message = "Too many attempts. Try again later.";
        break;
      default:
        message = e.message ?? "Something went wrong.";
    }

    showSnackbar(
        message,
        Colors.red,
        context
    );
  } catch (e) {
    print("UNKNOWN ERROR: $e");
    showSnackbar(
        "An unexpected error occurred.",
        Colors.red,
        context
    );
  }
}

void signOut(BuildContext context) async
{
  try
  {
    await FirebaseAuth.instance.signOut();

    showSnackbar(
        "Signed Out Successfully" ,
        Colors.black45 ,
        context
    );

    Navigator.pushAndRemoveUntil(
      context ,
      MaterialPageRoute(
        builder: (context) => SignIn() ,
      ) ,
          (route) => false ,
    );
  }
  catch (e)
  {
    showSnackbar(
        "Failed to sign out. Try again.",
        Colors.red,
        context
    );
    print(e);
  }
}

void showSnackbar(String content , Color color , BuildContext context)
{
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(content),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      padding: EdgeInsets.all(16.0),
      margin: EdgeInsets.all(16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(10)
      ),
      duration: const Duration(milliseconds: 1000),
    )
  );
}