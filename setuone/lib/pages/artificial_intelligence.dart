import 'package:flutter/material.dart';
import 'package:setuone/utils/texts.dart';
import 'browser.dart';

class ArtificialIntelligence extends StatefulWidget {
  const ArtificialIntelligence({super.key});

  @override
  State<ArtificialIntelligence> createState() => _ArtificialIntelligenceState();
}

class _ArtificialIntelligenceState extends State<ArtificialIntelligence> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ServicesText(
          text: 'Artificial Intelligence (AI) Services',
          fontSize: 18,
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
                      url: 'https://www.blackbox.ai/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/blackbox_ai_logo.png') ,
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
                      url: 'https://chatgpt.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/chatgpt_logo_svg.png') ,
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
                      url: 'https://claude.ai/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/Claude_AI_symbol.svg.png') ,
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
                      url: 'https://www.deepseek.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/deepseek_logo_svg.png') ,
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
                      url: 'https://github.com/copilot',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/github_copilot_logo_svg.png') ,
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
                      url: 'https://gemini.google.com/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/google_gemini_logo_svg.png') ,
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
                      url: 'https://www.perplexity.ai/',
                    ) ,
                  )
              );
            },
            child: Container(
              decoration: BoxDecoration(
                // color: Colors.blueAccent ,
                image: DecorationImage(
                  image: AssetImage('assets/images/perplexity_ai_logo_svg.png') ,
                ) ,
              ),
            ),
          ) ,
        ],
      ) ,
    );
  }
}
