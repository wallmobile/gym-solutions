import 'package:flutter/material.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import 'package:strong_kiddo/utils/common_widgets.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/data_persistence.dart';
import '../../dashboard/new_workout/widgets/square_filled_button.dart';


void showGuideBottomSheet(BuildContext context){
  showModalBottomSheet(
    context: context,
    barrierColor: AppColors.instance.shadowColor,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16),topRight: Radius.circular(16))),
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    builder: (context) {
      return const GuideBottomSheet();
    },
  ).then((value) async {
    await saveBoolToSharedPreferences('SHOW_GUIDE', false);
  },);
}

class GuideBottomSheet extends StatefulWidget {
  const GuideBottomSheet({super.key});

  @override
  State<GuideBottomSheet> createState() => _GuideBottomSheetState();
}

class _GuideBottomSheetState extends State<GuideBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, top: 16, right: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 8,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Colors.grey.shade400
            ),
          ),
          const SizedBox(height: 12),
          textWidget(title: AppString.guide, fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          const SizedBox(height: 16),
          textWidget(title: AppString.swipeRight, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
          const SizedBox(height: 14),
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                alignment: Alignment.centerLeft,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color:Colors.greenAccent,
                  borderRadius: BorderRadius.circular(14)
                ),
                child: const Icon(Icons.check,color: Colors.white,size: 24),
              ),
              Positioned(
                left: 70,
                right: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  alignment: Alignment.centerLeft,
                  width: double.maxFinite,
                  decoration:  BoxDecoration(
                    color:Colors.indigo.shade400,
                      borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: textWidget(
                          title: "${AppString.workout} 💪🏻",
                          fontSize: screenWidth(context) * .03,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      const Icon(Icons.swipe_right, color: Colors.white, size: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 10),
          textWidget(title: AppString.swipeLeft, fontSize: screenWidth(context) * .03, fontWeight: FontWeight.w500),
          const SizedBox(height: 10),
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                alignment: Alignment.centerRight,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color:Colors.redAccent,
                  borderRadius: BorderRadius.circular(14)
                ),
                child: const Icon(Icons.close,color: Colors.white,size: 24),
              ),
              Positioned(
                left: 0,
                right: 70,
                top: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  alignment: Alignment.centerLeft,
                  width: double.maxFinite,
                  decoration:  BoxDecoration(
                    color:Colors.cyan.shade300,
                      borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: textWidget(
                          title:"${AppString.gaming} 🎮",
                          fontSize: screenWidth(context) * .03,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      const Icon(Icons.swipe_left, color: Colors.white, size: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 40,
            child: SquareFilledButton(
              onTap: ()  {
                saveBoolToSharedPreferences('SHOW_GUIDE', false);
                Navigator.pop(context);
              },
              title: AppString.okay,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
