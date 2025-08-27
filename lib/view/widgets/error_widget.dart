import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/authentication/login_screen.dart';

import '../../utils/data_persistence.dart';
import '../../utils/utils.dart';
import '../dashboard/new_workout/widgets/square_filled_button.dart';

class ErrorWidgetScreen extends StatefulWidget {
  final String? title;
  const ErrorWidgetScreen({super.key, this.title});

  @override
  State<ErrorWidgetScreen> createState() => _ErrorWidgetScreenState();
}

class _ErrorWidgetScreenState extends State<ErrorWidgetScreen> {
  bool isInterNetAvailable = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        initCall();
      },
    );
  }

  void initCall() async {
    isInterNetAvailable = await Utils.checkInternet();
    clearAllData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: screenWidth(context) * .2),
              SvgPicture.asset(
                AppString.internalServerSvg,
                height: screenWidth(context) * .7,
              ),
              SizedBox(height: screenWidth(context) * .1),
              Text(
                AppString.internalServerError,
                style: textStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              SizedBox(height: screenWidth(context) * .03),
              Text(
                AppString.internalServerErrorMsg,
                style: textStyle(fontWeight: FontWeight.w500, fontSize: 14, color: Colors.grey).copyWith(height: 1.7),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 44,
        width: screenWidth(context) * .7,
        margin: const EdgeInsets.fromLTRB(40, 10, 40, 20),
        child: SquareFilledButton(
          onTap: () {
            clearAllData();
            Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginScreen()), (route) => false);
          },
          title: AppString.tryAgain,
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
