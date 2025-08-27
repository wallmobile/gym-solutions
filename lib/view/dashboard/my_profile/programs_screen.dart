import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';

import '../../../network/network_manager.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../../widgets/shimmer_widgets/list_tile_shimmer_widget.dart';

class ProgramsScreen extends StatefulWidget {
  final String customerUserId, trainerId, programId;
  const ProgramsScreen({super.key, required this.customerUserId, required this.trainerId, required this.programId});

  @override
  State<ProgramsScreen> createState() => _ProgramsScreenState();
}

class _ProgramsScreenState extends State<ProgramsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future initCall() async {
    mujjafarLog("ProgramsScreen:: ${widget.programId}");
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.fetchMyProgramsDetails(customerUserId: widget.customerUserId, context: context);
  }

  @override
  Widget build(BuildContext context) {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context);

    return LayoutBuilder(builder: (BuildContext ctx, BoxConstraints constraints) {
      if (constraints.maxWidth >= 600) {
        return const Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("Programs Screen"),
                Text("This page is coming soon! For now, please visit this page on a mobile device"),
              ],
            ),
          ),
        );
      } else {
        return Scaffold(
            appBar: appBarWidget(
              context: context,
              mainWidget: textWidget(title: AppString.myPrograms, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
              elevation: 0,
              icon: Icons.arrow_back_ios_rounded,
              centerTitle: true,
              onPressed: () {
                navigateToPreviousScreen(context);
              },
            ),
            body: homeScreenViewModel.loading
                ? ListTileShimmerWidget(
                    widthRatio: screenWidth(context) * 0.3,
                    heightRatio: 10,
                    scrollDirection: Axis.vertical,
                    isMoreIconVisible: true,
                    isTrailingButtonVisible: false,
                  )
                : homeScreenViewModel.programsModel == null || homeScreenViewModel.programsModel!.program!.isEmpty
                    ? EmptyWidget(title: AppString.noDataFound)
                    : Container(
                        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          itemCount: widget.programId.isEmpty
                              ? homeScreenViewModel.programsModel?.program?.length ?? 0
                              : homeScreenViewModel.programsModel!.program!.where((program) => program.programId == widget.programId).length,
                          itemBuilder: (context, index) {
                            final programsDetails = widget.programId.isEmpty
                                ? homeScreenViewModel.programsModel!.program![index]
                                : homeScreenViewModel.programsModel!.program!.firstWhere((program) => program.programId == widget.programId);
                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: GestureDetector(
                                onTap: () {
                                  homeScreenViewModel.checkProgramTime(
                                    customerUserId: widget.customerUserId,
                                    programMeetingLink: programsDetails.meetingLink!,
                                    startTimeStamp: programsDetails.startTimeStamp!,
                                    endTimeStamp: programsDetails.endTimeStamp!,
                                    programId: widget.programId.isEmpty ? programsDetails.programId! : widget.programId,
                                    context: context,
                                  );
                                },
                                child: Card(
                                  elevation: 1,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        textWidget(title: programsDetails.programName, fontSize: screenWidth(context) * 0.04, fontWeight: FontWeight.w600),
                                        const SizedBox(height: 10),
                                        Row(
                                          children: [
                                            Icon(Icons.access_time, color: AppColors.primaryLightColor, size: 18),
                                            const SizedBox(width: 2),
                                            textWidget(
                                                title: "${programsDetails.programStartTime} - ${programsDetails.programEndTime}",
                                                fontSize: screenWidth(context) * 0.036,
                                                fontWeight: FontWeight.normal),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );

                            // Container(
                            //   margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                            //   child: ListView.builder(
                            //     shrinkWrap: true,
                            //     physics: const BouncingScrollPhysics(),
                            //     itemCount: homeScreenViewModel.programsModel?.program!.length ?? 0,
                            //     itemBuilder: (context,index) {
                            //       final programsDetails = homeScreenViewModel.programsModel!.program![index];
                            //       return Container(
                            //         margin: const EdgeInsets.only(bottom: 8),
                            //         child: GestureDetector(
                            //           onTap: (){
                            //             homeScreenViewModel.checkProgramTime(customerUserId: widget.customerUserId,programMeetingLink: programsDetails.meetingLink!,
                            //                 startTimeStamp: programsDetails.startTimeStamp!,endTimeStamp: programsDetails.endTimeStamp!,programId: widget.programId ==  "" ? programsDetails.programId! : widget.programId,context: context);
                            //           },
                            //           child: Card(
                            //             elevation: 1,
                            //             shape: RoundedRectangleBorder(
                            //               borderRadius: BorderRadius.circular(5)
                            //             ),
                            //             child: Container(
                            //               padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 10),
                            //               child: Column(
                            //                 crossAxisAlignment: CrossAxisAlignment.start,
                            //                 children: [
                            //                   textWidget(title: programsDetails.programName, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
                            //                   const SizedBox(height: 10),
                            //                   Row(
                            //                     children: [
                            //                       Icon(Icons.access_time,color: AppColors.primaryLightColor,size: 18),
                            //                       const SizedBox(width: 2),
                            //                       textWidget(title: "${programsDetails.programStartTime} - ${programsDetails.programEndTime}", fontSize: screenWidth(context) * 0.036,fontWeight: FontWeight.normal),
                            //                     ],
                            //                   ),
                            //                 ],
                            //               ),
                            //             ),
                            //           ),
                            //         ),
                            //       );
                          },
                        ),
                      ));
      }
    });
  }
}
