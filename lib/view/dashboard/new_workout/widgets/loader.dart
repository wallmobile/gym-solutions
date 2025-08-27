import 'package:flutter/material.dart';
import 'package:strong_kiddo/main_common.dart';

import '../../../../utils/app_colors.dart';

class Loader{

  static bool _isLoading = false;

  static void show(context) {
    if (!_isLoading) {
      _isLoading = true;
      _hideAutomatically(navigatorKey.currentContext ?? context);
      showDialog(
        context: navigatorKey.currentContext ?? context,
        barrierColor: AppColors.instance.shadowColor,
        barrierDismissible: false,
        builder: (context) {
          return PopScope(
            canPop: false,
            child: Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: CircularProgressIndicator(
                  color: AppColors.primaryLightColor,
                  strokeWidth: 4,
                ),
              ),
            ),
          );
        },
      );
    }
  }

  static void hide(context){
    if(_isLoading){
      _isLoading = false;
     Navigator.pop(navigatorKey.currentContext ?? context);
    }
  }

  static void _hideAutomatically(context){
    Future.delayed(const Duration(seconds: 20),(){
      if(_isLoading){
        _isLoading = false;
       Navigator.pop(navigatorKey.currentContext ?? context);
      }
    });
  }

}