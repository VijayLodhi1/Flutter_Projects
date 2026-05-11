import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

void uploadUserDataToDB(String user_uid , File? profileImage , String username , String email) async
{
  try
  {
    final uuid = const Uuid().v4();

    // supabase_storage firebase_functions
    await Supabase.instance.client.storage.from('profiles').upload(
      '$uuid' ,
      profileImage! ,
    );
    String profileImageURL = Supabase.instance.client.storage.from('profiles').getPublicUrl(
      '$uuid'
    );

    await FirebaseFirestore.instance.collection("users").doc(uuid).set({
      "uuid" : uuid ,
      "user_uid" : user_uid ,
      "profile_image_url" : profileImageURL,
      "username" : username ,
      "email" : email ,
    });
  }
  catch(e)
  {
    print(e);
  }
}