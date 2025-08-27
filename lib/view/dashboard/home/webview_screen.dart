import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:strong_kiddo/utils/app_colors.dart';

import '../../../utils/common_widgets.dart';

class WebViewScreen extends StatefulWidget {
  final String link;
  const WebViewScreen({super.key, required this.link});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  bool showLoading = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.arrow_back_ios,
              )),
          title: textWidget(title: "", fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
          centerTitle: true,
        ),
        body: Container(
          color: AppColors.instance.scaffoldBack,
          child: Stack(
            children: [
              if (showLoading)
                Center(
                  child: CircularProgressIndicator(color: AppColors.primaryLightColor),
                ),
              InAppWebView(
                onProgressChanged: (_, progress) {
                  if (progress >= 100) {
                    setState(() {
                      showLoading = false;
                    });
                  }
                },
                initialUrlRequest: URLRequest(url: WebUri.uri(Uri.parse(widget.link))),
                initialSettings: InAppWebViewSettings(),
                onWebViewCreated: (InAppWebViewController controller) {},
              ),
            ],
          ),
        ));
  }
}
