import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:strong_kiddo/view_model/dashboard/workout/workout_view_model.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../../utils/app_string.dart';
import '../../../utils/common_widgets.dart';

class WorkoutPlansScreen extends StatefulWidget {
  final String customerUserId;
  const WorkoutPlansScreen({super.key, required this.customerUserId});

  @override
  State<WorkoutPlansScreen> createState() => _WorkoutPlansScreenState();
}

class _WorkoutPlansScreenState extends State<WorkoutPlansScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      initCall();
    });
  }
  Future<void> initCall() async {
    final classesViewModel = Provider.of<WorkOutViewModel>(context, listen: false);
    await classesViewModel.fetchWorkoutDetails(customerUserId: widget.customerUserId,context: context);
  }

  @override
  Widget build(BuildContext context) {
    final workOutViewModel = context.watch<WorkOutViewModel>();

    return LayoutBuilder(
        builder: (BuildContext ctx, BoxConstraints constraints) {
          if (constraints.maxWidth >= 600) {
            return const Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("Workout Plan"),
                    Text("This page is coming soon! For now, please visit this page on a mobile device"),
                  ],
                ),
              ),
            );
          }else{
            return Scaffold(
                appBar: appBarWidget(
                  context: context,
                  mainWidget: textWidget(title: AppString.workout, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
                  elevation: 0,
                  icon: Icons.arrow_back_ios_rounded,
                  centerTitle: true,
                  onPressed: (){
                    navigateToPreviousScreen(context);
                  },
                ),
                body: workOutViewModel.loading ? const CircularProgressIndicator() :
                SfPdfViewer.network(workOutViewModel.pdfLink)
            );
          }
        });
  }
}
