import 'package:flutter/material.dart';
import 'package:setuone/utils/texts.dart';
import 'browser.dart';

class Shopping extends StatefulWidget {
  const Shopping({super.key});

  @override
  State<Shopping> createState() => _ShoppingState();
}

class _ShoppingState extends State<Shopping> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ServicesText(
          text: 'Shopping Services',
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
                      url: 'https://www.amazon.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/amazon_logo.png') ,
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
                      url: 'https://www.flipkart.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/flipkart_logo.jpg') ,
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
                      url: 'https://glowroad.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/glowroad_logo.jpeg') ,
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
                      url: 'https://www.meesho.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/meesho_logo.jpg') ,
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
                      url: 'https://www.myntra.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/myntra_logo.jpeg') ,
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
                      url: 'https://www.shopsy.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/shopsy_logo.jpg') ,
                ) ,
              ),
            ),
          ) ,
        ],
      ) ,
    );
  }
}
