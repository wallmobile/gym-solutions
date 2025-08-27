
import 'package:filter_list/filter_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/profile/customer_my_coach_screen.dart';
import 'package:strong_kiddo/view/widgets/app_search_bar.dart';
import '../../../model/dashboard/fitness_center_trainer_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/home_screen_view_model.dart';
import '../membership_plan/membership_plan_screen.dart';
import '../new_workout/widgets/empty_widget.dart';
import '../new_workout/widgets/layout_widget.dart';

class TrainersListScreen extends StatefulWidget {
  final String customerUserId;
  final String trainerId;

  const TrainersListScreen({super.key, required this.customerUserId, required this.trainerId});

  @override
  State<TrainersListScreen> createState() => _TrainersListScreenState();
}

class _TrainersListScreenState extends State<TrainersListScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }

  Future<void> initCall() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await homeScreenViewModel.fetchFitnessCenterTrainers(customerUserId: widget.customerUserId,  context: context, categoryId: '', serviceType: '', cityName: '');
  }

  void openFilterDelegate() async {
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context, listen: false);
    await FilterListDelegate.show<YList>(
      context: context,
      list: homeScreenViewModel.fitnessCenterTrainers!.categoryList,
      onItemSearch: (user, query) {
        return user.title.toLowerCase().contains(query.toLowerCase());
      },
      tileLabel: (user) => user!.title,
      emptySearchChild: Center(child: Text('No category found')),
      searchFieldHint: 'Select Category',
      enableOnlySingleSelection: true,
      onApplyButtonClick: (list) async {
        if(list!.isNotEmpty) {
          await homeScreenViewModel.fetchFitnessCenterTrainers(customerUserId: widget.customerUserId,  context: context, categoryId: list[0].id, serviceType: '', cityName: '');
        }

      },
    );
  }
  @override
  Widget build(BuildContext context) {
    debugPrint("I AM PRINTED");
    final homeScreenViewModel = Provider.of<HomeScreenViewModel>(context);
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          elevation: 0,
          centerTitle: true,
          onPressed: (){
            Navigator.pop(context);

          },
          icon: Icons.arrow_back_ios_outlined,
          mainWidget: textWidget(title: AppString.ourTrainer, fontSize: screenWidth(context) * .04, fontWeight: FontWeight.w600),
          actions: [
            GestureDetector(
              onTap: () => openFilterDelegate(),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0,0,16,0),
                child:SvgPicture.asset(
                  AppString.filterAppliedSvg,
                  height: 24,
                  colorFilter: ColorFilter.mode(AppColors.secondaryColor, BlendMode.srcIn),
                ),
              ),
            )
          ],
        ),
        body: homeScreenViewModel.loading
            ? const MemberShipPlanShimmer()
            : homeScreenViewModel.fitnessCenterTrainers == null
            ? Center(child: EmptyWidget(title: AppString.noDataFound))
            : SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSearchBar(
                controller: homeScreenViewModel.searchTrainerController,
                onChanged: (p0) {
                  homeScreenViewModel.searchTrainer();
                },
                // TODO: convert this to all languages, due to limited time, i have not added language support
                hintText: "Search Trainers",
              ),
              SizedBox(height: 20),
              Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'Train with our ',
                    style: textStyle(fontSize:  screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
                    children: <TextSpan>[
                      TextSpan(
                        text: 'Qualified',
                        style:  textStyle(fontSize:  screenWidth(context) * 0.04,fontWeight: FontWeight.w600,color:AppColors.primaryLightColor),
                      ),
                      TextSpan(text: ' and ',style: textStyle(fontSize:  screenWidth(context) * 0.04,fontWeight: FontWeight.w600),),
                      TextSpan(
                        text: 'Experienced Trainers',
                        style:  textStyle(fontSize:  screenWidth(context) * 0.04,fontWeight: FontWeight.w600,color:AppColors.primaryLightColor),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              homeScreenViewModel.fitnessCenterTrainers!.trainersList.isEmpty ? Center(child: EmptyWidget(title: AppString.noDataFound)) : GridView.builder(
                itemCount: homeScreenViewModel.fitnessCenterTrainers!.trainersList.length,
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final trainer = homeScreenViewModel.fitnessCenterTrainers!.trainersList[index];
                  return GestureDetector(
                    onTap: (){
                      navigateToScreen(context, CustomerMyCoachScreen(customerUserId: widget.customerUserId, trainerId: trainer.trainerId, trainerUserId: trainer.trainerUserId));
                    },
                    child: TrainerCard(
                      name: trainer.trainerName,
                      activity: trainer.trainerSpecialisation,
                      score: trainer.trainerRatingsCount,
                      image: trainer.trainerProfilePic == "https://crm.proultimategyms.in/static/" ? "" : trainer.trainerProfilePic,
                      rating: double.parse(trainer.trainerRatings),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class TrainerCard extends StatelessWidget {
  final String name;
  final String activity;
  final String score;
  final String image ;
  final double rating;

  const TrainerCard({
    super.key,
    required this.name,
    required this.activity,
    required this.score,
    required this.image,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      //shape: RoundedRectangleBorder(borderRadius:BorderRadius.zero),
      elevation: 0,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          roundCircleProfileWidget(imageUrl: image ?? '', width: 80, height: 80),
          SizedBox(height: 8),
          Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 4),

          AbsorbPointer(
            absorbing: true,
            child: RatingBar.builder(
              initialRating: rating,
              itemSize: 18,
              minRating: 0,
              glowRadius: 20,
              unratedColor: AppColors.greyColor.withValues(alpha:0.3),
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemPadding: const EdgeInsets.symmetric(horizontal: 2),
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: Colors.amber,
              ),
              onRatingUpdate: (rating) {},
            ),
          ),
          //SizedBox(height: 20),
          Center(
            child: Card(
              shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(5)),elevation:1,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.37,
                    child: Text(
                      displayActivity(activity),
                      style: TextStyle(fontSize: 13,fontWeight: FontWeight.bold,),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  /*Text(
                    score,
                    style: TextStyle(color: Colors.blue),
                  ),*/
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String displayActivity(String ctivity) {
    if(activity == null || activity.isEmpty) {
      return "";
    } else {
      if(activity.contains(",")) {
        List<String> activityList = activity.split(",");
        if (activityList.length == 1) {
          return activityList[0];
        } else {
          return "${activityList[0]}, +${activityList.length - 1}";
        }
      } else {
        return activity;
      }
    }
  }
}