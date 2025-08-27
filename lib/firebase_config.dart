import 'dart:io';
import 'package:flutter/foundation.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_helper.dart';
import 'package:strong_kiddo/utils/app_string.dart';

class DefaultFirebaseConfig {

  static void setAppThemeAndFeatures(String packageName) {
    AppColors.getColors(packageName);
    AppHelper.getAppFeature(packageName);
  }
  /*@Deepak:- As discussed with Rohit, they are not using this right now. */
  /*static FirebaseOptions? getFirebaseOptions(String packageName) {
    FirebaseOptions? options;
    switch (packageName) {

      case AppString.proUltimateGymPackageName:
        AppColors.getColors(packageName);
        AppHelper.getAppFeature(packageName);
       *//* if (kIsWeb) {
          //Web
          options = const FirebaseOptions(
            apiKey: "AIzaSyC-nLCOR2dyd9TfmbvVZEVOzo46ES7Agm0",
            authDomain: "ydl-life-customer-app.firebaseapp.com",
            projectId: "ydl-life-customer-app",
            storageBucket: "ydl-life-customer-app.appspot.com",
            messagingSenderId: "47068832063",
            appId: "1:47068832063:web:fccac1c40e929fa048b38a",
            measurementId: "G-0N1MM2Q085",
          );
        } else if (Platform.isIOS || Platform.isMacOS) {
          // iOS and MacOS
        } else {
          //Android
          options = const FirebaseOptions(
              apiKey: "AIzaSyC-nLCOR2dyd9TfmbvVZEVOzo46ES7Agm0",
              authDomain: "ydl-life-customer-app.firebaseapp.com",
              projectId: "ydl-life-customer-app",
              storageBucket: "ydl-life-customer-app.appspot.com",
              messagingSenderId: "47068832063",
              appId: "1:47068832063:web:fccac1c40e929fa048b38a",
              measurementId: "G-0N1MM2Q085");
        }*//*
        break;

      case AppString.ydlNewPackageName:
        AppColors.getColors(packageName);
        AppHelper.getAppFeature(packageName);
        if (kIsWeb) {
          //Web
          options = const FirebaseOptions(
              apiKey: "AIzaSyCVCbx000j28msYZDo26afPqB3lqokyDj0",
              authDomain: "ydl-customer-universal.firebaseapp.com",
              databaseURL: "https://ydl-customer-universal.firebaseio.com",
              projectId: "ydl-customer-universal",
              storageBucket: "ydl-customer-universal.appspot.com",
              messagingSenderId: "9946901414",
              appId: "1:9946901414:web:b1058e4aa410544d91bd67",
              measurementId: "G-0Q84VNQVFT");
        } else if (Platform.isIOS || Platform.isMacOS) {
          // iOS and MacOS
        } else {
          //Android
          options = const FirebaseOptions(
              apiKey: "AIzaSyCVCbx000j28msYZDo26afPqB3lqokyDj0",
              authDomain: "ydl-customer-universal.firebaseapp.com",
              databaseURL: "https://ydl-customer-universal.firebaseio.com",
              projectId: "ydl-customer-universal",
              storageBucket: "ydl-customer-universal.appspot.com",
              messagingSenderId: "9946901414",
              appId: "1:9946901414:web:b1058e4aa410544d91bd67",
              measurementId: "G-0Q84VNQVFT");
        }
        break;

      default:
        break;
    }
    return options;
  }*/
}
