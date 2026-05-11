import 'package:flutter/material.dart';
import 'package:setuone/utils/texts.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Browser extends StatefulWidget {

  final String url;

  const Browser({super.key, required this.url});

  @override
  State<Browser> createState() => _BrowserState();
}

class _BrowserState extends State<Browser> {

  bool _hasLoadedPage = false;
  bool _isLoading = false;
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
            } ,
          )
      )
    ..loadRequest(
      Uri.parse(widget.url)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ServicesText(
          text: 'SetuOne',
          fontSize: 25,
        ),
      ),
      body: Column(
        children: [
          if(_isLoading)
            LinearProgressIndicator() ,
          Expanded(
            child: Stack(
              children: [
                if(_hasLoadedPage)
                  WebViewWidget(
                    controller: _webViewController,
                  ),

                if(_isLoading)
                  Center(
                    child: CircularProgressIndicator(),
                  ) ,
              ],
            ),
          ) ,
        ],
      ),
    );
  }
}
