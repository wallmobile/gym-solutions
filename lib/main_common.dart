import 'package:easy_localization/easy_localization.dart';
//import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/firebase_config.dart';
import 'package:strong_kiddo/launcher/app_config.dart';
import 'package:strong_kiddo/theme/theme_changer.dart';
import 'package:strong_kiddo/theme/theme_data.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/splash_screen.dart';
import 'package:strong_kiddo/view_model/authentication/authentication.dart';
import 'package:strong_kiddo/view_model/community/community_profile_view_model.dart';
import 'package:strong_kiddo/view_model/community/community_view_model.dart';
import 'package:strong_kiddo/view_model/community/my_timeline_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/articles/articles_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/classes/classes_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/coach_profile/coach_profile_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/diary/client_diary_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/diet/diet_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/homework/challenge_post_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/measurement/client_measurement_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/my_profile/fitness_form_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/new_workout/workout_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/offers/offers_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/trackers/trackers_view_model.dart';
import 'package:strong_kiddo/view_model/dashboard/workout/workout_view_model.dart';
import 'package:strong_kiddo/view_model/glucose_tracker/glucose_view_model.dart';
import 'package:strong_kiddo/view_model/habit_tracker/habit_tracker_view_model.dart';

import 'utils/app_string.dart';
import 'view_model/community/community_post_likes_view_model.dart';
import 'view_model/dashboard/diet/diet_plans_history_model.dart';
import 'view_model/dashboard/diet/diet_upcoming_plans_model.dart';
import 'view_model/dashboard/homework/homework_view_model.dart';
import 'view_model/dashboard/recipes/recipes_view_model.dart';
import 'view_model/set_goal/set_goal_view_model.dart';

final navigatorKey = GlobalKey<NavigatorState>();
AppConfig? appConfig;

String currentLocale = navigatorKey.currentContext?.locale.toStringWithSeparator() ?? 'en_US';

void commonMain(AppConfig config) async {
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return buildErrorWidget(details);
  };
  appConfig = config;
  // @Deepak:- this function is created as we stop using Firebase.
  DefaultFirebaseConfig.setAppThemeAndFeatures(appConfig!.packageName!);
  // @Deepak:- As discussed with Rohit, they are not using this right now.
 //  FirebaseOptions? firebaseOptions = DefaultFirebaseConfig.getFirebaseOptions(appConfig!.packageName!);
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    systemNavigationBarColor: AppColors.primaryDarkColor,
    statusBarColor: AppColors.primaryLightSoftColor,
  ));

  await EasyLocalization.ensureInitialized();
  // @Deepak:- As discussed with Rohit, they are not using this right now.
  // Firebase.initializeApp(options: firebaseOptions);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx) => ThemeChanger()),
        ChangeNotifierProvider(create: (ctx) => Authentication()),
        ChangeNotifierProvider(create: (ctx) => CommunityViewModel()),
        ChangeNotifierProvider(create: (ctx) => MyTimeLineViewModel()),
        ChangeNotifierProvider(create: (ctx) => CommunityProfileViewModel()),
        ChangeNotifierProvider(create: (ctx) => CommunityPostLikesViewModel()),
        ChangeNotifierProvider(create: (ctx) => HomeScreenViewModel()),
        ChangeNotifierProvider(create: (ctx) => ClassesViewModel()),
        ChangeNotifierProvider(create: (ctx) => HomeWorkViewModel()),
        ChangeNotifierProvider(create: (ctx) => ChallengePostViewModel()),
        ChangeNotifierProvider(create: (ctx) => ClientDiaryViewModel()),
        ChangeNotifierProvider(create: (ctx) => ClientMeasurementViewModel()),
        ChangeNotifierProvider(create: (ctx) => FitnessFormViewModel()),
        ChangeNotifierProvider(create: (ctx) => TrackersViewModel()),
        ChangeNotifierProvider(create: (ctx) => CoachProfileViewModel()),
        ChangeNotifierProvider(create: (ctx) => RecipesViewModel()),
        ChangeNotifierProvider(create: (ctx) => DietViewModel()),
        ChangeNotifierProvider(create: (ctx) => WorkOutViewModel()),
        ChangeNotifierProvider(create: (ctx) => WorkoutTrackerViewModel()),
        ChangeNotifierProvider(create: (ctx) => OffersViewModel()),
        ChangeNotifierProvider(create: (ctx) => HabitTrackerViewModel()),
        ChangeNotifierProvider(create: (ctx) => SetGoalViewModel()),
        ChangeNotifierProvider(create: (ctx) => DietUpcomingPlansModel()),
        ChangeNotifierProvider(create: (ctx) => DietPlansHistoryModel()),
        ChangeNotifierProvider(create: (ctx) => ArticlesViewModel()),
        ChangeNotifierProvider(create: (ctx) => GlucoseViewModel()),
      ],
      child: EasyLocalization(
        supportedLocales: const [
          Locale('en', 'US'),
          Locale('th', 'TH'),
          Locale('ja', 'JP'),
          Locale('id', 'ID'),
          Locale('hi', 'IN'),
          Locale("mr", "IN"),
          Locale("gu", "IN"),
          Locale("ta", "IN"),
          Locale("te", "IN"),
          Locale("pa", "IN"),
          Locale("kn", "IN"),
          Locale("ml", "IN"),
          Locale("or", "IN"),
          Locale('fr', 'FR'),
          Locale('ar', 'AE'),
        ],
        path: AppString.languagePath,
        saveLocale: true,
        fallbackLocale: const Locale('en', 'US'),
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (BuildContext context) {
        final themeChanger = Provider.of<ThemeChanger>(context);
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          title: appConfig!.appName!,
          themeMode: themeChanger.themeMode,
          theme: ThemeDecider().lightTheme,
          darkTheme: ThemeDecider().darkTheme,
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          home: const SplashScreen(),
        );
      },
    );
  }
}
