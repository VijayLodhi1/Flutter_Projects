import 'package:flutter/material.dart';
import 'package:setuone/api_s/function.dart';
import 'package:setuone/pages/browser.dart';
import 'package:setuone/utils/texts.dart';

class Google extends StatefulWidget {
  const Google({super.key});

  @override
  State<Google> createState() => _GoogleState();
}

class _GoogleState extends State<Google> {

  var data;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    data = fetchData();
    // var decoded = jsonDecode(data);
    print(data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ServicesText(
          text: 'Google Services',
          fontSize: 25,
        ) ,
      ),
      body: GridView(
        padding: EdgeInsets.all(16.0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2 ,
          crossAxisSpacing: 8 ,
          mainAxisSpacing: 8 ,
        ),
        children: [
          InkWell(
            onTap: ()
            {
              Navigator.push(
                  context ,
                  MaterialPageRoute(
                    builder: (context) => Browser(
                      url: 'https://www.google.com/?authuser=0',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/google.png') ,
                ) ,
              ),
            ),
          ) ,

          InkWell(
            onTap: ()
            {
              Navigator.push(
                  context ,
                  MaterialPageRoute(
                    builder: (context) => Browser(
                      url: 'https://mail.google.com/mail/?authuser=0',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/gmail_icon__2020__svg.png') ,
                ) ,
              ),
            ),
          ) ,

          InkWell(
            onTap: ()
            {
              Navigator.push(
                  context ,
                  MaterialPageRoute(
                    builder: (context) => Browser(
                      url: 'https://drive.google.com/?authuser=0',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/google_drive_icon__2020__svg.png') ,
                ) ,
              ),
            ),
          ) ,

          InkWell(
            onTap: ()
            {
              Navigator.push(
                  context ,
                  MaterialPageRoute(
                    builder: (context) => Browser(
                      url: 'https://www.youtube.com/?authuser=0',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/youtube_logo.jpg') ,
                ) ,
              ),
            ),
          ) ,
        ],
      ) ,
    );
  }
}
