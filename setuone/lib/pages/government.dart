import 'package:flutter/material.dart';
import 'package:setuone/utils/texts.dart';
import 'browser.dart';

class Government extends StatefulWidget {
  const Government({super.key});

  @override
  State<Government> createState() => _GovernmentState();
}

class _GovernmentState extends State<Government> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ServicesText(
          text: 'Government Services',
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
                      url: 'https://chayan.mponline.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/chayanmponinelimited_logo.png') ,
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
                      url: 'https://evikas.mpkrishi.mp.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/evikaspranali_logo.png') ,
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
                      url: 'https://dte.mponline.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mpdte_logo.png') ,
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
                      url: 'https://esb.mp.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mpesb_logo.jpg') ,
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
                      url: 'https://mpeuparjan.mp.gov.in/mpeuparjan25/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mpeuparjan_logo.png') ,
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
                      url: 'https://mpedistrict.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mploksevaguarantee_logo.png') ,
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
                      url: 'https://www.mponline.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mponlinelimited_logo.png') ,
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
                      url: 'https://mprojgar.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mprojgar_logo.png') ,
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
                      url: 'https://www.tribal.mp.gov.in/mptaas/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/mptaas_logo.jpg') ,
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
                      url: 'https://samagra.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/samagraportal_logo.png') ,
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
                      url: 'https://webgis2.mpbhulekh.gov.in/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/webgis2.0_logo.png') ,
                ) ,
              ),
            ),
          ) ,
        ],
      ) ,
    );
  }
}
