import 'package:flutter/material.dart';
import 'package:setuone/pages/artificial_intelligence.dart';
import 'package:setuone/pages/education.dart';
import 'package:setuone/pages/google.dart';
import 'package:setuone/pages/government.dart';
import 'package:setuone/pages/over_the_top.dart';
import 'package:setuone/pages/shopping.dart';
import 'package:setuone/pages/social_media.dart';
import 'package:setuone/utils/constants.dart';
import 'package:setuone/utils/texts.dart';
import 'package:setuone/widgets/drawer_category.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {

  @override
  Widget build(BuildContext context) {
    // if(Constants.isLoadingDrawer)
    // {
    //   return const Scaffold(
    //     body: Center(
    //       child: CircularProgressIndicator(),
    //     ),
    //   );
    // }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Categories" ,
        ),
      ),
      drawerEdgeDragWidth: MediaQuery.of(context).size.width ,
      drawer: DrawerCategory() ,
      body: ListView(
        padding: EdgeInsets.all(40.0),
        children: [
          Column(
            spacing: 12,
            children: [
              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context) => Government() ,
                    ) ,
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Government",
                    ),
                  ),
                ),
              ),

              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context) => ArtificialIntelligence() ,
                    ) ,
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Artificial Intelligence (AI)",
                    ),
                  ),
                ),
              ),

              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context) => SocialMedia() ,
                    ) ,
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Social Media",
                    ),
                  ),
                ),
              ),

              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context)=> OverTheTop() ,
                    ) ,
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Over The Top (OTT)",
                    ) ,
                  ),
                ),
              ),

              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context) => Google() ,
                    ),
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Google",
                    ) ,
                  ),
                ),
              ),

              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context) => Shopping() ,
                    ) ,
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Shopping",
                    ),
                  ),
                ),
              ),

              InkWell(
                onTap: ()
                {
                  Navigator.push(
                    context ,
                    MaterialPageRoute(
                      builder: (context) => Education() ,
                    ) ,
                  );
                },
                child: Card(
                  child: ListTile(
                    title: CategoryText(
                      text: "Education",
                    ),
                  ),
                ),
              ),
            ],
          ) ,
        ],
      ),
    );
  }
}
