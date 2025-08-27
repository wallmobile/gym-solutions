import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/utils/common_api_helper.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/my_workout_plan_screen.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/empty_widget.dart';
import 'package:strong_kiddo/view/profile/widgets/circular_avatar.dart';
import 'package:strong_kiddo/view/widgets/full_screen_video_player_widget.dart';
import 'package:strong_kiddo/view/widgets/textfield_with_unit.dart';

import '../../../model/community/my_timeline_model.dart';
import '../../../model/dashboard/my_profile/comment.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/community/community_profile_view_model.dart';
import '../../dashboard/new_workout/widgets/push_up_tile.dart';
import '../../widgets/read_more_html.dart';

class TimelineTile extends StatefulWidget {
  final AllPost allPost;
  final String customerUserId;
  final Widget trailingPopupMenu;

  const TimelineTile({super.key, required this.allPost, required this.customerUserId, required this.trailingPopupMenu});

  @override
  State<TimelineTile> createState() => _TimelineTileState();
}

class _TimelineTileState extends State<TimelineTile> {
  bool animateLike = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 14),
          dense: true,
          horizontalTitleGap: 6,
          leading: CircularAvatarWidget(
            height: 35,
            radius: 20,
            imageUrl: widget.allPost.customerUserProfilePic,
          ),
          title: Text(
            widget.allPost.customerUserName,
            style: textStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          trailing: widget.trailingPopupMenu,
        ),
        GestureDetector(
          onDoubleTap: () {
            setState(() {
              animateLike = true;
            });
            Future.delayed(const Duration(milliseconds: 1000), () {
              setState(() {
                animateLike = false;
              });
            });
            if (!widget.allPost.isLiked) {
              likePost();
            }
          },
          child: Stack(
            children: [
              ImageTile(
                image: widget.allPost.post.trim(),
                height: screenWidth(context),
                width: double.maxFinite,
                fit: BoxFit.cover,
              ),
              if (widget.allPost.videoURL.isNotEmpty)
                Positioned(
                  top: screenWidth(context) * .1,
                  bottom: screenWidth(context) * .1,
                  left: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () {
                      navigateToScreen(context, FullScreenVideoPlayerWidget(videoUrl: widget.allPost.videoURL));
                    },
                    child: Icon(CupertinoIcons.play_arrow_solid, size: 30, color: Colors.white),
                  ),
                ),
              if (animateLike)
                Positioned(
                  top: screenWidth(context) * .1,
                  bottom: screenWidth(context) * .1,
                  left: 0,
                  right: 0,
                  child: Lottie.asset('assets/animations/like.json'),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (widget.allPost.postText.isNotEmpty)...[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ReadMoreHtmlText(
              data: widget.allPost.postText,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Divider(color: AppColors.greyColor, height: 20),
          ),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    animateLike = true;
                  });
                  Future.delayed(const Duration(milliseconds: 1000), () {
                    setState(() {
                      animateLike = false;
                    });
                  });
                  likePost();
                },
                child: widget.allPost.isLiked ? Icon(Icons.favorite, color: AppColors.redCherry, size: 26) : Icon(Icons.favorite_outline_outlined, color: Colors.grey.shade500, size: 26),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () {
                  showCommentsBottomSheet(widget.allPost);
                },
                child: SvgPicture.asset(
                  AppString.commentRoundedSvg,
                  height: 22,
                  colorFilter: ColorFilter.mode(AppColors.instance.textColor, BlendMode.srcIn),
                ),
              ),
              const Spacer(),
              Text(
                widget.allPost.postCreatedAt,
                style: textStyle(color: Colors.grey.shade800, fontSize: 12, fontWeight: FontWeight.w500),
              )
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: widget.allPost.likesCount == '0'
              ? const SizedBox.shrink()
              : Row(
                  children: [
                    SvgPicture.asset(
                      AppString.likedUsersSvg,
                      height: 22,
                    ),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(text: 'Liked by', style: textStyle(fontSize: 12)),
                          // TextSpan(text: ' KnE ', style: textStyle(fontSize: 12,fontWeight: FontWeight.w600)),
                          // TextSpan(text: 'and', style: textStyle(fontSize: 12)),
                          TextSpan(text: ' ${widget.allPost.likesCount} ', style: textStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          // TextSpan(text: 'others', style: textStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
        if (widget.allPost.commentsCount != '0')
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "${widget.allPost.commentsCount} Comments",
              style: textStyle(fontWeight: FontWeight.w600, fontSize: 12),
            ),
          ),
      ],
    );
  }

  void likePost() async {
    setState(() {
      widget.allPost.isLiked = !widget.allPost.isLiked;
    });
    CommonApiHelper.instance.likeUnlikePost(
      context: context,
      customerUserId: widget.customerUserId,
      postID: widget.allPost.postId,
      userType: widget.allPost.customerUserType,
    );
    try {
      int t = int.parse(widget.allPost.likesCount);
      if (!widget.allPost.isLiked) {
        t--;
      } else {
        t++;
      }
      setState(() {
        widget.allPost.likesCount = t.toStringAsFixed(0);
      });
    } catch (_) {}
  }

  void showCommentsBottomSheet(AllPost allPost) {
    showModalBottomSheet(
      context: context,
      barrierColor: AppColors.instance.shadowColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16))),
      builder: (context) {
        return CommentsScreen(allPost: allPost);
      },
    ).then((value) {
      setState(() {});
    });
  }
}

class CommentsScreen extends StatefulWidget {
  final AllPost allPost;

  const CommentsScreen({super.key, required this.allPost});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  bool isReply = false;
  bool viewMoreReply = false;
  AllCommentElement? selectedComment;
  String selectedUser = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  void initCall() async {
    final communityProfileViewModel = Provider.of<CommunityProfileViewModel>(context, listen: false);
    await communityProfileViewModel.commentList(widget.allPost.postId, context);
    communityProfileViewModel.commentController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final communityProfileViewModel = context.watch<CommunityProfileViewModel>();
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 16, left: 16, right: 16),
      child: Column(
        children: [
          Container(
            height: 8,
            width: 50,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(6), color: Colors.grey.shade400),
          ),
          const SizedBox(height: 12),
          Text(
            AppString.comments,
            style: textStyle(fontSize: screenWidth(context) * .035, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 12),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (communityProfileViewModel.commentLoading) ListTileShimmer(itemCount: 5),
                  if (communityProfileViewModel.comment.allComments.isEmpty && !communityProfileViewModel.commentLoading)
                    EmptyWidget(title: 'No Comments available', imageSvg: AppString.commentRoundedSvg, color: AppColors.instance.antiScaffoldColor),
                  if (communityProfileViewModel.comment.allComments.isNotEmpty && !communityProfileViewModel.commentLoading)
                    ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: communityProfileViewModel.comment.allComments.length,
                      itemBuilder: (context, index) {
                        final comment = communityProfileViewModel.comment.allComments[index];
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              horizontalTitleGap: 4,
                              dense: true,
                              leading: CircularAvatarWidget(
                                height: 30,
                                radius: 16,
                                imageUrl: comment.customerUserProfilePic,
                              ),
                              title: Text(
                                comment.customerUserName,
                                style: textStyle(fontSize: 12, fontWeight: FontWeight.w600),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comment.comment,
                                    maxLines: 2,
                                    overflow: TextOverflow.clip,
                                    style: textStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                  ),
                                  const SizedBox(height: 2),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        isReply = true;
                                        selectedComment = comment;
                                        selectedUser = comment.customerUserName;
                                      });
                                    },
                                    child: Text(
                                      AppString.reply,
                                      style: textStyle(fontSize: 10, fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ],
                              ),
                              trailing: GestureDetector(
                                onTap: () {},
                                child: PopupMenuButton(
                                  position: PopupMenuPosition.under,
                                  onSelected: (value) {
                                    if (value == 'delete') {
                                      communityProfileViewModel.deleteComment(postId: widget.allPost.postId, commentId: comment.commentId, context: context);
                                    }
                                    if (value == 'block') {
                                      communityProfileViewModel.blockUser(context: context);
                                    }
                                  },
                                  itemBuilder: (context) => [
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: Text(
                                        AppString.delete,
                                        style: textStyle(color: Colors.redAccent),
                                      ),
                                    ),
                                    PopupMenuItem(
                                      value: 'block',
                                      child: Text(
                                        AppString.block,
                                        style: textStyle(color: Colors.redAccent),
                                      ),
                                    ),
                                  ],
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                  icon: Icon(Icons.more_vert_outlined, color: AppColors.instance.antiScaffoldColor, size: 24),
                                ),
                              ),
                            ),
                            if (!comment.vieMoreReply && comment.subComments.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    comment.vieMoreReply = true;
                                  });
                                },
                                child: Text(
                                  'View ${comment.subComments.length} more replies',
                                  style: textStyle(fontSize: 10, color: Colors.black54),
                                ),
                              ),
                            if (comment.vieMoreReply)
                              Align(
                                alignment: Alignment.centerRight,
                                child: ListView(
                                  shrinkWrap: true,
                                  children: comment.subComments.map((e) {
                                    return Row(
                                      children: [
                                        SizedBox(height: 20, width: 40),
                                        Expanded(
                                          child: ListTile(
                                            contentPadding: EdgeInsets.zero,
                                            horizontalTitleGap: 4,
                                            dense: true,
                                            leading: CircularAvatarWidget(height: 30, radius: 16, imageUrl: comment.customerUserProfilePic),
                                            title: Text(
                                              e.customerUserName,
                                              style: textStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                            ),
                                            subtitle: Text(
                                              e.comment,
                                              style: textStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                            ),
                                            trailing: GestureDetector(
                                              onTap: () {},
                                              child: PopupMenuButton(
                                                position: PopupMenuPosition.under,
                                                onSelected: (value) {
                                                  if (value == 'delete') {
                                                    communityProfileViewModel.deleteComment(postId: widget.allPost.postId, commentId: e.commentId, context: context);
                                                  }
                                                  if (value == 'block') {
                                                    communityProfileViewModel.blockUser(context: context);
                                                  }
                                                },
                                                itemBuilder: (context) => [
                                                  PopupMenuItem(
                                                      value: 'delete',
                                                      child: Text(
                                                        AppString.delete,
                                                        style: textStyle(color: Colors.redAccent),
                                                      )),
                                                  PopupMenuItem(
                                                      value: 'block',
                                                      child: Text(
                                                        AppString.block,
                                                        style: textStyle(color: Colors.redAccent),
                                                      )),
                                                ],
                                                padding: EdgeInsets.zero,
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                                icon: Icon(Icons.more_vert_outlined, color: AppColors.instance.antiScaffoldColor, size: 24),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  SizedBox(height: screenWidth(context) * .2),
                ],
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isReply)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.vertical(top: Radius.circular(4))),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(
                      'Replying to $selectedUser',
                      style: textStyle(fontWeight: FontWeight.w400, fontSize: screenWidth(context) * .03),
                    ),
                    trailing: GestureDetector(
                      onTap: () {
                        setState(() {
                          isReply = false;
                          selectedUser = '';
                        });
                      },
                      child: Icon(
                        Icons.cancel_outlined,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              TextfieldWithUnit(
                controller: communityProfileViewModel.commentController,
                title: '',
                keyboardType: TextInputType.text,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]'))],
                onlyNumbersAllowed: false,
                showTitle: false,
                suffix: GestureDetector(
                  onTap: () {
                    if (isReply) {
                      communityProfileViewModel.addComment(postId: widget.allPost.postId, commentId: selectedComment?.commentId ?? '', context: context).then(
                        (value) {
                          if (value == true) {
                            try {
                              int t = int.parse(widget.allPost.commentsCount);
                              t++;
                              setState(() {
                                widget.allPost.commentsCount = t.toStringAsFixed(0);
                              });
                            } catch (_) {}
                          }
                        },
                      );
                    } else {
                      communityProfileViewModel.addComment(postId: widget.allPost.postId, commentId: '', context: context).then(
                        (value) {
                          if (value == true) {
                            try {
                              int t = int.parse(widget.allPost.commentsCount);
                              t++;
                              setState(() {
                                widget.allPost.commentsCount = t.toStringAsFixed(0);
                              });
                            } catch (_) {}
                          }
                        },
                      );
                    }
                    setState(() {
                      isReply = false;
                    });
                  },
                  child: Icon(Icons.send, color: AppColors.primaryLightColor),
                ),
                padding: EdgeInsets.zero,
                contentPadding: EdgeInsets.all(10),
                hintText: AppString.comment,
              ),
            ],
          ),
          const SizedBox(height: 20)
        ],
      ),
    );
  }
}
