
import 'package:flutter/material.dart';


class LayoutWidget extends StatelessWidget {
  final double maxWidth;
  final Widget child;
  final Color? background;

  const LayoutWidget({super.key, required this.child, this.maxWidth = 600, this.background});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
      if (constraints.maxWidth >= maxWidth) {
        final width = MediaQuery.of(context).size.width;
        return Material(
          color:background,
          child: Container(
            color: background,
            margin: EdgeInsets.symmetric(horizontal: width * .3),
            child: child,
          ),
        );
        /* return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                    child: Image.asset(
                      appConfig!.splashLogoAsset!,
                      width: 150,
                    )),
                const Text("Warning:"),
                const Text("This page is coming soon! For now, please visit this page on a mobile device"),
              ],
            ),
          ),
        );
        */
      } else {
        return child;
      }
    });
  }
}
