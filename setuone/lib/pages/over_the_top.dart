import 'package:flutter/material.dart';
import 'package:setuone/utils/texts.dart';
import 'browser.dart';

class OverTheTop extends StatefulWidget {
  const OverTheTop({super.key});

  @override
  State<OverTheTop> createState() => _OverTheTopState();
}

class _OverTheTopState extends State<OverTheTop> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ServicesText(
          text: 'Artificial Intelligence (AI) Services',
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
                      url: 'https://www.primevideo.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/amazonprimevideo_logo.png') ,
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
                      url: 'https://www.hotstar.com/in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/jiohotsar_logo.jpeg') ,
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
                      url: 'https://www.mxplayer.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mxplayer_logo_svg.png') ,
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
                      url: 'https://www.netflix.com/in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/netflix_logo.png') ,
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
                      url: 'https://www.sonyliv.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/sonyliv_logo.png') ,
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
                      url: 'https://www.zee5.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/zee5_logo.png') ,
                ) ,
              ),
            ),
          ) ,
        ],
      ) ,
    );
  }
}
