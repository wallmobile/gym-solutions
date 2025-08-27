import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';
import 'package:strong_kiddo/view/dashboard/community/community_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/home_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/qr_scanner_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/delete_popup.dart';
import 'package:strong_kiddo/view/dashboard/pt/pt_plan_listing_screen.dart';

import '../../../utils/app_string.dart';
import '../../profile/customer_my_profile_screen.dart';

class NormalBottomNavigationBar extends StatefulWidget {
  final String customerUserId, trainerId;
  const NormalBottomNavigationBar({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<NormalBottomNavigationBar> createState() => _NormalBottomNavigationBarState();
}

class _NormalBottomNavigationBarState extends State<NormalBottomNavigationBar> {
  int _selectedIndex = 0;
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(
        customerUserId: widget.customerUserId,
        trainerId: widget.trainerId,
      ),
      CommunityScreen(
        customerUserId: widget.customerUserId,
        trainerId: widget.trainerId,
      ),
      QRScannerScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId, isBackAllow: false),
      PtPlanListingScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId),
      CustomerMyProfileScreen(
        trainerId: widget.trainerId,
        customerUserType: "Customer",
        customerUserId: widget.customerUserId,
        screenType: "nav_bar",
        trainerUserId: widget.trainerId,
      ),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        showDeletePopUp(
          context: context,
          onConfirm: () {
            SystemNavigator.pop(animated: true);
          },
          onCancel: () {
            Navigator.pop(context);
          },
          icon: Icons.exit_to_app_outlined,
          iconColor: AppColors.primaryLightColor,
          title: AppString.exitApp,
          subTitle: AppString.exitAppMsg,
        );
      },
      child: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: svgWidget(svgImagePath: AppString.homeSvg, context: context),
              label: AppString.home,
            ),
            BottomNavigationBarItem(
              icon: svgWidget(svgImagePath: AppString.communitySvg, context: context),
              label: AppString.community,
            ),
            BottomNavigationBarItem(
              icon: svgWidget(svgImagePath: AppString.qrCodeSvg, context: context),
              label: AppString.qrScan,
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                height: 24,
                width: 24,
                child: svgWidget(svgImagePath: AppString.personalTrainingSvg, context: context),
              ),
              label: AppString.pt,
            ),
            BottomNavigationBarItem(
              icon: svgWidget(svgImagePath: AppString.userSvg, context: context),
              label: AppString.profile,
            ),
          ],
        ),
      ),
    );
  }
}
