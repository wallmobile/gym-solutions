import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:strong_kiddo/utils/app_colors.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/view/dashboard/community/community_screen.dart';
import 'package:strong_kiddo/view/dashboard/home/home_screen.dart';
import '../../profile/customer_my_profile_screen.dart';

class BottomNavBar extends StatefulWidget {
  final String customerUserId, trainerId;
  const BottomNavBar({super.key, required this.customerUserId, required this.trainerId});


  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late List<Widget> screens;
  int _index = 0;
  @override
  void initState() {
    super.initState();
    screens = [
      HomeScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId,),
      CommunityScreen(customerUserId: widget.customerUserId, trainerId: widget.trainerId,),
      CustomerMyProfileScreen(trainerId: widget.trainerId, customerUserType: "Customer", customerUserId: widget.customerUserId, trainerUserId: widget.trainerId, screenType: "navigateToMyProfile",),
    ];
  }
  final _pageController = PageController();
  @override
  void dispose() {
    super.dispose();
    _pageController.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
          itemCount: 3,
          controller: _pageController,
          onPageChanged: (page){
            setState(() {
              _index= page;
            });
          },
          itemBuilder:(context,position){
            return Center(child: screens[position]);
          }),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: AppColors.scaffoldColor,
        color: Theme.of(context).primaryColor,
        height: 60,
        items: [
          SvgPicture.asset(
            AppString.homeSvg,
            colorFilter: const ColorFilter.mode(
                AppColors.whiteColor, BlendMode.srcIn
            ),
          ),
          SvgPicture.asset(
            AppString.communitySvg,
            colorFilter: const ColorFilter.mode(
                AppColors.whiteColor, BlendMode.srcIn
            ),
          ),
          SvgPicture.asset(
            AppString.userSvg,
            colorFilter: const ColorFilter.mode(
                AppColors.whiteColor, BlendMode.srcIn
            ),
          ),
        ],
        onTap: (index) {
          setState(() {
            _index =index;
          });
          _pageController.jumpToPage(index);
        },
        index: _index,
      ),
    );
  }
}