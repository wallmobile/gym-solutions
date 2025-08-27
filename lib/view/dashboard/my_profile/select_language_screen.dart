import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:strong_kiddo/view/dashboard/new_workout/widgets/layout_widget.dart';

import '../../../../../utils/app_colors.dart';
import '../../../../../utils/app_string.dart';
import '../../../../../utils/common_widgets.dart';
class SelectLanguageScreen extends StatefulWidget {
  const SelectLanguageScreen({super.key});

  @override
  State<SelectLanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<SelectLanguageScreen> {
  bool isSelected = false;
  TextEditingController searchController = TextEditingController();
  List<Widget> generateLanguageListTiles(BuildContext context) {
    return AppString.languageOptions.map((option) {
      Locale locale = option["locale"];
      return Column(
        children: [
          ListTile(
            leading: Image.asset(option["image"], width: 35),
            title: textWidget(title: option["name"], fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w600),
            trailing: SizedBox(
              width: 40,
              child: context.locale == locale ? Icon(Icons.check_circle_sharp, color: AppColors.primaryLightColor) : Container(),
            ),
            onTap: () {
              context.setLocale(locale);
              navigateToPreviousScreen(context);
              setState(() {
                isSelected = !isSelected;
              });
            },
          ),
          Divider(color: AppColors.borderColor.withValues(alpha:0.6)),
        ],
      );
    }).toList();
  }


  @override
  Widget build(BuildContext context) {
    return LayoutWidget(
      child: Scaffold(
        appBar: appBarWidget(
          context: context,
          mainWidget: textWidget(title: AppString.selectLanguage, fontSize: screenWidth(context) * 0.04,fontWeight: FontWeight.w600),
          elevation: 0,
          icon: Icons.arrow_back_ios,
          centerTitle: true,
          onPressed: () {
            navigateToPreviousScreen(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: customSearchableList<Map<String, dynamic>>(
              context,
              15,
              "Search language",
              "Search Language",
              initialList: AppString.languageOptions,
              onTap: (option)  {
                Locale locale = option["locale"];
                context.setLocale(locale);
                navigateToPreviousScreen(context);
                setState(() {
                  isSelected = !isSelected;
                });
              },
              filter: (value) => AppString.languageOptions.where((element) => (element["name"].toString().trim().toLowerCase().contains(value.trim().toLowerCase()))).toList(),
              searchTextController: searchController,
              itemBuilder: (option) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Image.asset(option["image"], width: 35),
                  title: textWidget(title: option["name"], fontSize: screenWidth(context) * 0.036, fontWeight: FontWeight.w600),
                  trailing: SizedBox(
                    width: 40,
                    child: context.locale == option["locale"] ? Icon(Icons.check_circle_sharp, color: AppColors.primaryLightColor) : Container(),
                  ),onTap: () {
                  context.setLocale(option["locale"]);
                  navigateToPreviousScreen(context);
                  setState(() {
                    isSelected = !isSelected;
                  });
                },),
              )),
        ),/*SingleChildScrollView(
                  child: Column(
                    children: [

                      // ...generateLanguageListTiles(context),

                      /*ListTile(
                        leading: Image.asset(AppString.englishImg, width: 35,),
                        title: TextWidget(title: AppString.english, fontSize: screenWidth(context) * 0.036,fontWeight: FontWeight.w600),
                        trailing: SizedBox(
                          width: 40,
                          child: context.locale.toString() == 'en_US'  ? Icon(Icons.check_circle_sharp, color: AppColors.primaryLightColor) : Container(),
                        ),
                        onTap: (){
                          context.setLocale(const Locale("en","US"));
                          navigateToPreviousScreen(context);
                          setState(() {
                            isSelected = !isSelected;
                          });
                        },
                      ),
                      Divider(color: AppColors.borderColor.withValues(alpha:0.6),),
                      ListTile(
                        leading: Image.asset(AppString.thaiImg, width: 35,),
                        title: TextWidget(title: AppString.thai, fontSize: screenWidth(context) * 0.036,fontWeight: FontWeight.w600),
                        trailing: SizedBox(
                          width: 40,
                          child: context.locale.toString() == 'th_TH' ? Icon(Icons.check_circle_sharp, color: AppColors.primaryLightColor) : Container(),
                        ),
                        onTap: (){
                          context.setLocale(const Locale("th","TH"));
                          navigateToPreviousScreen(context);
                          setState(() {
                            isSelected = !isSelected;
                          });
                        },
                      ),*/
                      Divider(color: AppColors.borderColor.withValues(alpha:0.6),),
                    ],
                  ),
                ),*/
      ),
    );
  }
}
