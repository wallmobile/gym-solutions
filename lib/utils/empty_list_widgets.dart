import 'package:flutter/material.dart';
import 'package:strong_kiddo/model/community/comments_model.dart';
import 'package:strong_kiddo/model/community/community_post_like_model.dart';
import 'package:strong_kiddo/model/community/my_timeline_model.dart';
import 'package:strong_kiddo/utils/app_string.dart';
import '../model/dashboard/diary/client_diary_model.dart';
import '../model/dashboard/homework/challenge_board_model.dart';
import '../model/dashboard/homework/challenge_leader_board_model.dart';
import '../model/dashboard/measurement/client_measurement_model.dart';
import '../model/dashboard/recipes/diet_item_listing_model.dart';

// Widget communityErrorWidgetMaker(CustomerCommunityHomePage customerCommunityHomePage, retryListener)
// {
//   return Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: <Widget>[
//       Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Text(customerCommunityHomePage.errorMessage),
//       ),
//       ElevatedButton(
//         onPressed: retryListener,
//         child: const Text('RETRY'),
//       )
//     ],
//   );
// }
// Widget communityEmptyListWidgetMaker(CustomerCommunityHomePage customerCommunityHomePage)
// {
//   return Center(child: Text(AppString.noCommunity));
// }
Widget commentsErrorWidgetMaker(CommentsModel commentsModel, retryListener)
{
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text("Error In comment-list"),
        // child: Text(commentsModel.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}
Widget commentsEmptyListWidgetMaker(CommentsModel commentsModel)
{
  return Center(child: Text(AppString.noDataFound));
}


Widget myTimeLineErrorWidgetMaker(MyTimeLineModel myTimeLineModel, retryListener) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text("Error"),
        // child: Text(commentsModel.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}
Widget myTimeLineEmptyListWidgetMaker(MyTimeLineModel myTimeLineModel)
{
  return Center(child: Text(AppString.noPost));
}

Widget communityPostLikeErrorWidgetMaker(CommunityPosLikeModel communityPosLikeModel, retryListener)
{
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text("Error In Likes"),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}
Widget communityPostLikeEmptyListWidgetMaker(CommunityPosLikeModel communityPosLikeModel)
{
  return Center(child: Text(AppString.noDataFound));
}

Widget challengePostErrorWidgetMaker(ChallengeBoardModel challengeBoardModel, retryListener)
{
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(challengeBoardModel.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}
Widget challengeEmptyListWidgetMaker(ChallengeBoardModel challengeBoardModel)
{
  return Center(child: Text(AppString.noDataFound));
}

Widget challengeLeaderBoardErrorWidgetMaker(ChallengeLeaderBoardModel challengeLeaderBoardModel, retryListener)
{
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(challengeLeaderBoardModel.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}

Widget challengeLeaderBoardEmptyListWidgetMaker(ChallengeLeaderBoardModel challengeLeaderBoardModel)
{
  return Text(AppString.noDataFound);
}

Widget clientDiaryErrorWidget(ClientDiaryModel trainerNotifications, retryListener) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(trainerNotifications.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}

Widget  clientDiaryEmptyListWidget(ClientDiaryModel trainerNotifications) {
  return Center(child: Text(AppString.noDataFound));
}

Widget measurementErrorWidgetMaker(ClientMeasurementsModel clientMeasurementsModel, retryListener)
{
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text("Error In Measurement List"),
        // child: Text(commentsModel.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}

Widget measurementEmptyListWidgetMaker(ClientMeasurementsModel clientMeasurementsModel)
{
  return Center(child: Text(AppString.noDataFound));
}

// Widget errorWidgetMaker(CustomerWeightListModel customerWeightListModel, retryListener) {
//   return Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: <Widget>[
//       Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Text(customerWeightListModel.errorMessage),
//       ),
//       ElevatedButton(
//         onPressed: retryListener,
//         child: const Text('RETRY'),
//       )
//     ],
//   );
// }

// Widget emptyListWidgetMaker(CustomerWeightListModel customerWeightListModel)
// {
//   return Center(child: Text(AppString.noDataFound));
// }


Widget recipeErrorWidget(RecipeDiet dietItemListingModel, retryListener) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(dietItemListingModel.errorMessage),
      ),
      ElevatedButton(
        onPressed: retryListener,
        child: const Text('RETRY'),
      )
    ],
  );
}

Widget  recipeEmptyListWidget(RecipeDiet dietItemListingModel) {
  return Center(child: Text(AppString.noDataFound));
}
