import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../firebase_functions/authentication_functions.dart';
import '../utils/constants.dart';

class DrawerCategory extends StatefulWidget {
  const DrawerCategory({super.key});

  @override
  State<DrawerCategory> createState() => _DrawerCategoryState();
}

class _DrawerCategoryState extends State<DrawerCategory> {

  Map<String , dynamic> _userData = {};

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserDataFromDB();
  }

  // firestore_functions
  void getUserDataFromDB()
  {
    FirebaseFirestore.instance
        .collection('users')
        .where('user_uid' , isEqualTo: FirebaseAuth.instance.currentUser!.uid).snapshots()
        .listen((QuerySnapshot querySnapshot){
      if(querySnapshot.docs.isNotEmpty)
      {
        Map<String , dynamic> userData = querySnapshot.docs.first.data() as Map<String, dynamic>;
        print(userData);
        setState(() {
          _userData = userData;
          Constants.isLoadingDrawer = false;
        });
      }
      else
      {
        print("No user data found");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Theme.of(context).primaryColor,
        child: ListView(
          children: [
            Container(
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              margin: const EdgeInsets.all(10),
              child: DrawerHeader(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: _userData['profile_image_url'] != null
                          ? NetworkImage(_userData['profile_image_url'])
                          : null,
                      child: _userData['profile_image_url'] == null
                          ? const Icon(Icons.person, size: 50)
                          : null,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      _userData['username'] ?? "No username",
                    ),

                    Text(
                      _userData['email'] ?? "No email",
                    ),
                  ],
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: const Text(
                      "Settings",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    onTap: () {},
                  ),

                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text(
                      "Profile",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    onTap: () {},
                  ),

                  ListTile(
                    leading: const Icon(Icons.help),
                    title: const Text(
                      "Help & Support",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    onTap: () {},
                  ),

                  ListTile(
                    leading: Image.asset('assets/images/logo_icon_setuone.png'),
                    title: const Text(
                      "About SetuOne",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    onTap: () {},
                  ),

                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: const Text(
                      "Sign Out",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    onTap: () {
                      signOut(context);
                    },
                  ),
                ],
              ),
            ),

            Container(
              height: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(color: Colors.white),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "SetuOne",
                    style: GoogleFonts.gravitasOne(
                      fontSize: 30,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "Design and Developed by",
                    style: GoogleFonts.openSans(
                      fontSize: 15,
                      color: Colors.black45,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.all(10),
                    child: Image.asset('assets/images/lodhi_tech_solutions_logo.png'),
                  ),
                  Text(
                    "version 1.0.0",
                    style: GoogleFonts.openSans(
                      fontSize: 15,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
