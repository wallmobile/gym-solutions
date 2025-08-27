import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/main_common.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';
import 'package:strong_kiddo/view_model/authentication/authentication.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin{

  @override
  void initState() {
    super.initState();
    final authentication = Provider.of<Authentication>(context, listen: false);
    authentication.startTime(context);
  }
  @override
  Widget build(BuildContext context) {
    return LayoutWidget(
      child: Scaffold(
          body: Center(child: Image.asset(appConfig!.splashLogoAsset!,width: screenWidth(context) * 0.5))
      ),
    );
  }

}
