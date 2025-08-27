import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/app_colors.dart';

import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/community/community_profile_view_model.dart';
import '../../widgets/shimmer_widgets/container_shimmer_widget.dart';

class CircularAvatarWidget extends StatelessWidget {
  final String?   imageUrl;
  final double? radius;
  final double? height;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? color;

  const CircularAvatarWidget({
    super.key,
    this.imageUrl,
    this.radius,
    this.height,
    this.backgroundColor,
    this.borderColor,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: height,
      height: height,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: CachedNetworkImage(
        imageUrl: imageUrl ?? 'https://i.imghippo.com/files/JEnTe1726142262.png',
        fit: BoxFit.cover,
        placeholder: (context, url) => CircleAvatarShimmerWidget(width: height ?? 70, height: height ?? 70),
        errorWidget: (context, url, error) => Image.asset(AppString.noProfileImg),
      ),
    );
  }
}

class EditCircularAvatar extends StatefulWidget {
  final double? height;

  const EditCircularAvatar({super.key, this.height});

  @override
  State<EditCircularAvatar> createState() => _EditCircularAvatarState();
}

class _EditCircularAvatarState extends State<EditCircularAvatar> {
  // @override
  // Widget build(BuildContext context) {
  //   final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);
  //   return Center(
  //     child: Stack(
  //       clipBehavior: Clip.none,
  //       children: [
  //         CircleAvatar(
  //           radius: 55,
  //           backgroundColor: AppColors.whiteColor,
  //           child: SizedBox(
  //             height: widget.height ?? 110,
  //             width: widget.height ?? 110,
  //             child: ClipOval(
  //               child: roundCircleProfileWidget(
  //                       imageUrl: communityProfileViewModel.communityProfileModel?.customerUserProfilePic ?? "",
  //                       width: 40,
  //                       height: 40,
  //                     ),
  //             ),
  //           ),
  //         ),
  //           Positioned(
  //             right: 0,
  //             bottom: 1,
  //             child: GestureDetector(
  //               onTap: () async {
  //                 communityProfileViewModel.selectImageFromGalleryOrCamera(selectedFileOption: AppString.gallery, context: context);
  //               },
  //               child: Container(
  //                 height: 30,
  //                 width: 30,
  //                 decoration: BoxDecoration(color: AppColors.secondaryColor, borderRadius: BorderRadius.circular(8)),
  //                 child: const Icon(Icons.mode_edit_outline_outlined, color: AppColors.whiteColor, size: 20),
  //               ),
  //             ),
  //           ),
  //       ],
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context);

    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
            radius: 55,
            backgroundColor: AppColors.whiteColor,
            child: SizedBox(
              height: widget.height ?? 110,
              width: widget.height ?? 110,
              child: ClipOval(
                child: roundCircleProfileWidget(
                  imageUrl: communityProfileViewModel.communityProfileModel?.customerUserProfilePic ?? "",
                  width: 40,
                  height: 40,
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 1,
            child: Row(
              children: [
                // Edit Icon
                GestureDetector(
                  onTap: () async {
                    communityProfileViewModel.selectImageFromGalleryOrCamera(
                      selectedFileOption: AppString.gallery,
                      context: context,
                    );
                  },
                  child: Container(
                    height: 30,
                    width: 30,
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.mode_edit_outline_outlined, color: AppColors.whiteColor, size: 18),
                  ),
                ),

                // Camera Icon
                GestureDetector(
                  onTap: () async {
                    communityProfileViewModel.selectImageFromGalleryOrCamera(
                      selectedFileOption: AppString.camera,
                      context: context,
                    );
                  },
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: AppColors.secondaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.photo_camera, color: AppColors.whiteColor, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}
