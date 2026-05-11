import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class LoadURL extends StatefulWidget {
  const LoadURL({super.key});

  @override
  State<LoadURL> createState() => _LoadURLState();
}

class _LoadURLState extends State<LoadURL> {
  bool _hasLoadedPage = false;
  bool _isLoading = false;
  var _url = TextEditingController();
  late final WebViewController _webViewController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
          NavigationDelegate(
              onPageStarted: (_url)
              {
                setState(() {
                  _isLoading = true;
                  _hasLoadedPage = true;
                });
              } ,
              onPageFinished: (url)
              {
                setState(() {
                  _isLoading = false;
                });
              } ,
              onWebResourceError: (error)
              {
                setState(() {
                  _isLoading = false;
                });

                // showSnackbar(
                //   error.description.isEmpty
                //       ? ""
                //       : "Failed to load link"
                // );
              } ,
          )
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "URL Yatra" ,
        ),
        elevation: 10,
      ),
      body: Column(
        children: [
          if(_isLoading)
            LinearProgressIndicator() ,

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _url ,
                    decoration: InputDecoration(
                      hint: Text(
                        "Enter URL here" ,
                        style: TextStyle(
                          fontSize: 18 ,
                        ),
                      ),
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
                      )
                    ),
                  ),
                ) ,
                SizedBox(
                  width: 5,
                ) ,
                ElevatedButton(
                  onPressed: _isLoading
                    ? null
                    : ()
                      {
                        final input = _url.text.trim();

                        if(input.isEmpty)
                        {
                          showSnackbar("Please enter a URL");
                          return;
                        }

                        Uri? uri;

                        try
                        {
                          uri = Uri.parse(
                            input.startsWith('https')
                                ? input
                                : 'https://$input/' ,
                          );
                        }
                        catch(_)
                        {
                          showSnackbar("Invalid link");
                          return;
                        }

                        if(!uri.hasAbsolutePath || uri.host.isEmpty)
                        {
                          showSnackbar('Invalid URL');
                          return;
                        }

                        _webViewController.loadRequest(uri);
                        showSnackbar("Loading..");
                      } ,
                  child: Text(
                    "Load" ,
                    style: TextStyle(
                      fontSize: 18 ,
                    ),
                  ),
                ) ,
                SizedBox(
                  width: 5,
                ) ,
                ElevatedButton(
                  onPressed: ()
                  {
                    _url.clear();
                  },
                  child: Text(
                    "Clear" ,
                    style: TextStyle(
                      fontSize: 18 ,
                    ),
                  ),
                ) ,
              ],
            ),
          ) ,
          Expanded(
            child: Stack(
              children: [
                if(_hasLoadedPage)
                  WebViewWidget(
                    controller: _webViewController,
                  ),

                if(!_hasLoadedPage)
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundImage: NetworkImage('https://i.pinimg.com/originals/f4/5d/f3/f45df3bf76a72e99b51f44e808408e62.jpg'),
                        ) ,
                        SizedBox(
                            height: 12
                        ),
                        Text(
                          "Enter a URL to get started" ,
                          style: TextStyle(
                            fontSize: 18 ,
                            fontWeight: FontWeight.bold ,
                          ),
                        ),
                      ],
                    ),
                  ),

                if(_isLoading)
                  Center(
                    child: CircularProgressIndicator(),
                  ) ,
              ],
            ),
          ) ,
        ],
      )
    );
  }

  void showSnackbar(String content)
  {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(content),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20) ,
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
        )
    );
  }
}
