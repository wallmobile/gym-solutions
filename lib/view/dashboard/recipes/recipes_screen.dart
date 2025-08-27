// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:strong_kiddo/view/widgets/full_screen_image_view_widget.dart';
// import 'package:strong_kiddo/view_model/dashboard/home_screen_view_model.dart';
// import '../../../utils/app_colors.dart';
// import '../../../utils/app_string.dart';
// import '../../../utils/common_widgets.dart';
// import '../../widgets/shimmer_widgets/challenge_description_shimmer_widget.dart';
// import 'package:youtube_player_iframe/youtube_player_iframe.dart';
//
// import '../../widgets/shimmer_widgets/container_desktop_shimmer_widget.dart';
//
// class RecipesScreen extends StatefulWidget {
//   final String masterItemId;
//   const RecipesScreen({super.key,required this.masterItemId});
//
//   @override
//   State<RecipesScreen> createState() => _RecipesScreenState();
// }
//
// class _RecipesScreenState extends State<RecipesScreen> {
//   YoutubePlayerController? _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       initCall();
//     });
//   }
//   String hexColor = AppColors.primaryLightColor.value.toRadixString(16).substring(2);
//
//   Future initCall() async {
//     final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
//     await homeScreenViewModel.fetchRecipeDetails(masterItemId: widget.masterItemId,context: context);
//     if (homeScreenViewModel.youTubeVideoUrl != "") {
//       _controller = YoutubePlayerController.fromVideoId(
//         videoId: homeScreenViewModel.youTubeVideoUrl,
//         autoPlay: false,
//         params: YoutubePlayerParams(showFullscreenButton: true,color: hexColor),
//       );
//       setState(() {});
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final recipesViewModel = context.watch<HomeScreenViewModel>();
//
//     return LayoutBuilder(
//         builder: (BuildContext ctx, BoxConstraints constraints) {
//       if (constraints.maxWidth >= 600) {
//         return const Scaffold(
//           body: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text("Recipes Screen"),
//                 Text("This page is coming soon! For now, please visit this page on a mobile device"),
//               ],
//             ),
//           ),
//         );
//       } else {
//         return Scaffold(
//           appBar: appBarWidget(
//             context: context,
//             mainWidget: textWidget(title: AppString.recipes, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
//             elevation: 0,
//             icon: Icons.arrow_back_ios_rounded,
//             centerTitle: true,
//             onPressed: () {
//               navigateToPreviousScreen(context);
//             },
//           ),
//           body: recipesViewModel.loading ? const ChallengeDescriptionWidget() :
//           ListView.builder(
//             shrinkWrap: true,
//             physics: const BouncingScrollPhysics(),
//             itemCount: recipesViewModel.recipeDetailsModel?.dietList.length ?? 0,
//             // itemCount: 1,
//             itemBuilder: (context, index){
//               final recipeDetails = recipesViewModel.recipeDetailsModel!.dietList[index];
//               return SizedBox(
//                 child: Column(
//                   children: [
//                     (recipeDetails.videoLink).isEmpty ?
//                     (recipeDetails.image).isEmpty ? Container() :
//                     GestureDetector(
//                         onTap: (){
//                           navigateToScreen(context, FullScreenImageViewWidget(imageUrl: recipeDetails.image));
//                         },
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(4),
//                           child: CachedNetworkImage(
//                             imageUrl: recipeDetails.image,
//                             fit: BoxFit.cover,
//                             width: screenWidth(context) * 0.25,
//                             placeholder: (context, url) =>  ContainerDeskTopShimmerWidget(widthRatio: screenWidth(context), heightRatio: 150),
//                             errorWidget: (context, url, error) => Image.asset(AppString.noImageFound,fit: BoxFit.cover),
//                           ),
//                         )) :
//                     Container(
//                       child: _controller == null ? Container() : YoutubePlayer(
//                         backgroundColor: AppColors.primaryLightColor,
//                         key: ObjectKey(_controller),
//                         enableFullScreenOnVerticalDrag: false,
//                         controller: _controller!,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 10),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Image.asset(recipeDetails.isVeg == "1" ? AppString.vegImg: AppString.nonVegImg,width: 15,),
//                               const SizedBox(width: 5),
//                               SizedBox(
//                                   child: textWidget(title: recipeDetails.itemName, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600,overflow: TextOverflow.ellipsis)
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 20),
//                           Card(
//                             elevation: 1,
//                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
//                             child: Container(
//                               padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     children: [
//                                       Image.asset(AppString.kcalImg,width: 14),
//                                       const SizedBox(width: 5),
//                                       textWidget(title: AppString.calories, fontSize: screenWidth(context) * 0.043,fontWeight: FontWeight.w600),
//                                       Expanded(
//                                         child: Row(
//                                           mainAxisAlignment: MainAxisAlignment.end,
//                                           children: [
//                                             textWidget(title: "${recipeDetails.calories} ${AppString.kcal}", fontSize: screenWidth(context) * 0.035,fontWeight: FontWeight.w600),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   const SizedBox(height: 15),
//                                   Row(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       blockWidget(title: AppString.proteins,imagePath: AppString.proteinsImg,subTitle:  "${recipeDetails.protiensInGms} ${AppString.gm}", context: context),
//                                       blockWidget(title: AppString.carbs,imagePath: AppString.carbsImg,subTitle:  "${recipeDetails.carbsInGms} ${AppString.gm}", context: context),
//                                       blockWidget(title: AppString.fats,imagePath: AppString.fatsImg,subTitle:  "${recipeDetails.fatsInGms} ${AppString.gm}", context: context),
//                                       blockWidget(title: AppString.fiber,imagePath: AppString.fiberImg,subTitle:  "${recipeDetails.fibersInGms} ${AppString.gm}", context: context),
//                                     ],
//                                   )
//
//                                 ],
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                     )
//
//                   ],
//                 ),
//               );
//             },
//           ),
//
//         );
//       }}
//     );
//   }
// }
