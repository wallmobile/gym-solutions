import 'package:flutter/material.dart';
import 'package:flutter_paginator_ns/flutter_paginator.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view/dashboard/diet/add_food_screen.dart';
import '../../../network/network_manager.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';
import '../../../view_model/dashboard/diet/diet_view_model.dart';

class FilterFoodScreen extends StatefulWidget {
  const FilterFoodScreen({super.key,required this.mealId, required this.customerUserId, required this.recordDate});
  final String customerUserId;
  final String mealId;
  final DateTime recordDate;
  @override
  State<FilterFoodScreen> createState() => _FilterFoodScreenState();
}

class _FilterFoodScreenState extends State<FilterFoodScreen> {
  final GlobalKey<PaginatorState> paginationGlobalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }
  Future<void> initCall() async {
    final dietViewModel = Provider.of<DietViewModel>(context, listen: false);
     await dietViewModel.fetchDietCategory(context);
  }
  @override
  Widget build(BuildContext context) {
    final dietViewModel = context.watch<DietViewModel>();

    return Scaffold(
      appBar:  appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.selectCategory, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
          elevation: 0,
          // icon: Icons.arrow_back_ios_rounded,
          centerTitle: true,
          // onPressed: (){
          //   navigateToPreviousScreen(context);
          // },
          actions: [
            // IconButton(onPressed: (){}, icon: const FaIcon(FontAwesomeIcons.bell)),
            IconButton(onPressed: (){
              navigateToPreviousScreen(context);
            }, icon: const  Icon(Icons.cancel_outlined))

          ], onPressed: () {  }
      ),
      body:dietViewModel.dietCategoryList.dietCategory == null? const Center(child: CircularProgressIndicator()):
      Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child:
              ListView.builder(itemBuilder: (BuildContext context,int index)
              {
                return GestureDetector(
                  onTap: (){
                    mujjafarLog('dished${dietViewModel.dietCategoryList.dietCategory![index].dietCategoryId!}');
                    nextScreenReplace(context, AddFoodScreen(customerUserId: widget.customerUserId, mealId: widget.mealId, dietCategoryId: dietViewModel.dietCategoryList.dietCategory![index].dietCategoryId!, recordDate: widget.recordDate,));
                  },
                  child:

                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  ListTile(
                  leading: Text("${dietViewModel.dietCategoryList.dietCategory![index].dietCategoryName}",
                  ),),
                      const Divider(color: Colors.grey,)
                    ],
                  ),
                );
                }, itemCount: dietViewModel.dietCategoryList.dietCategory!.length,),
            )
          ],
        ),
      ),
    );
  }
}
