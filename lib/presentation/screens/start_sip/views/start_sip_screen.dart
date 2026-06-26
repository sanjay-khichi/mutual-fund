// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:mf_flutter/presentation/common/common_app_bar.dart';
// import 'package:mf_flutter/presentation/common/custom_tabbar/custom_tabbar.dart'
//     as tab;
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:intl/intl.dart';
// import 'package:mf_flutter/assets.dart';
// import 'package:mf_flutter/presentation/common/bottom_sheet_widget.dart';
// import 'package:mf_flutter/presentation/common/colors.dart';
// import 'package:mf_flutter/presentation/common/common_dashboard_card/investment_decoration.dart';
// import 'package:mf_flutter/presentation/common/strings.dart';
// import 'package:mf_flutter/presentation/common/text.dart';
// import 'package:mf_flutter/presentation/common/themes.dart';
// import 'package:mf_flutter/presentation/screens/nominee/service/nominee_get_sc.dart';
// import 'package:mf_flutter/presentation/screens/nominee/view_model/nominee_vm.dart';
// import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/confirm_otp_page.dart';
// import 'package:mf_flutter/presentation/screens/one_time_investement/views/screens/one_time_investment_page.dart';
// import 'package:mf_flutter/presentation/screens/one_time_investement/views/widgets/custom_container_form_field.dart';
// import 'package:mf_flutter/presentation/screens/start_sip/widgets/frequency_chip.dart';
// import 'package:mf_flutter/presentation/screens/start_sip/widgets/quick_fund_details.dart';
// import 'package:mf_flutter/presentation/utils/navigation.dart';
// import 'package:mf_flutter/presentation/utils/navigation_service.dart';
// import 'package:mf_flutter/presentation/utils/utils.dart';
// import 'package:provider/provider.dart';
//
// class OneTimeInvestmentPage extends StatefulWidget {
//   const OneTimeInvestmentPage({super.key, required this.fundName});
//   final String fundName;
//   @override
//   State<OneTimeInvestmentPage> createState() => _OneTimeInvestmentPageState();
// }
//
// class _OneTimeInvestmentPageState extends State<OneTimeInvestmentPage>
//     with TickerProviderStateMixin {
//   bool isError = false;
//   bool isChecked = false;
//   bool isOpenSIPDate = false;
//   TextEditingController textEditingController = TextEditingController();
//   TabController? tabController;
//   int _selectedFrequencyIndex = 0;
//   FocusNode _focusNode = FocusNode();
//   @override
//   void dispose() {
//     // TODO: implement dispose
//     _focusNode.dispose();
//     super.dispose();
//   }
//
//   final nomineeVM = Provider.of<NomineeListVM>(
//       NavigationService.navigatorKey.currentState!.context,
//       listen: false);
//
//   @override
//   void initState() {
//     WidgetsFlutterBinding.ensureInitialized()
//         .addPostFrameCallback((timeStamp) {});
//     // fetchData();
// // final data = nomineeService.getNomineeListSC();
//     tabController = TabController(length: 3, vsync: this);
//     super.initState();
//   }
//
//   // Future<void> fetchData() async {
//   //   WidgetsBinding.instance.addPostFrameCallback((_) async {
//   //     await nomineeVM.getNominee();
//   //     await Future.delayed(const Duration(seconds: 5));
//   //     await nomineeVM.fetchRelationsList();
//   //     setState(() {});
//   //   });
//   // }
//
//   ErrorModel isValidation() {
//     if (isError == false) {
//       return ErrorModel(isError: false, message: "");
//     } else if (!isNotEmptyCondition(textEditingController.text)) {
//       return ErrorModel(
//           isError: true, message: "Enter a valid investment amount");
//     } else if (int.parse(textEditingController.text) < 1000) {
//       return ErrorModel(
//           isError: true, message: "Minimum investment amount is ₹1,000");
//     } else {
//       return ErrorModel(isError: false, message: "");
//     }
//   }
//
//   final TextEditingController sipDobController = TextEditingController();
//   List<String> frequencyList = ['Monthly', 'Weekly', 'Daily'];
//   int _selectedTabIndex = 0;
//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;
//     return Scaffold(
//       appBar: commonAppBar(
//           title: _selectedTabIndex == 0 ? "One time investment" : 'start SIP',
//           context: context),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20.0),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Expanded(
//                     flex: 10,
//                     child: Text(
//                       widget.fundName,
//                       style: textTheme().titleLarge,
//                     ),
//                   ),
//                   SizedBox(
//                     width: 10.sp,
//                   ),
//                   Expanded(
//                     child: InkWell(
//                       key: ValueKey('quick_fund_bottomsheet'),
//                       onTap: () {
//                         if (oneTimeVM.model.fundSize != null) {
//                           commonMutualFundsBottomSheet(context,
//                               bottomSheetBoxConstraints:
//                               BoxConstraints(
//                                   maxHeight:
//                                   MediaQuery.sizeOf(context)
//                                       .height *
//                                       0.65),
//                               bgColor: setColor(
//                                   light: lightCardColor,
//                                   dark: darkCardColor),
//                               padding: EdgeInsets.all(32.sp),
//                               titleTextSize: 18.sp,
//                               titleTextStyle: textTheme()
//                                   .titleMedium
//                                   ?.copyWith(
//                                   fontWeight: FontWeight.w800,
//                                   fontSize: 18.sp),
//                               child: QuickFundDetailsInfoWidget(
//                                   oneTimeVM.model),
//                               title: widget.name);
//                         }
//                       },
//                       child: SvgPicture.asset(
//                         Assets
//                             .packages_mf_flutter_icons_mutual_funds_filter_svg,
//                         colorFilter: ColorFilter.mode(
//                             setColor(
//                                 light: lightPrimaryIconColor,
//                                 dark: darkPrimaryIconColor),
//                             BlendMode.srcIn),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(
//               height: 30.sp,
//             ),
//             Stack(
//               clipBehavior: Clip.none,
//               alignment: Alignment.topCenter,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                   child: Container(
//                     padding: const EdgeInsets.only(
//                         bottom: 20, top: 50, left: 18, right: 18),
//                     width: size.width,
//                     decoration: BoxDecoration(
//                         color: setColor(
//                             light: lightCardColor, dark: darkCardColor),
//                         borderRadius: BorderRadius.circular(16),
//                         boxShadow: [
//                           BoxShadow(
//                             color: greyColor.withOpacity(0.5),
//                             blurRadius: 14,
//                             offset: const Offset(0, 0),
//                             blurStyle: BlurStyle.outer,
//                           ),
//                         ]),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         const SizedBox(height: 10),
//                         SizedBox(
//                           child: CustomContainerTestField(
//                             title: "Instalment amount",
//                             controller: textEditingController,
//                             // focus: _focusNode,
//                             isError: isValidation(),
//                             isOpen: _focusNode.hasFocus,
//                             callback: () {
//                               setState(() {
//                                 oneTimeVM.isError = true;
//                               });
//                             },
//                             prefix: Text(
//                               "₹",
//                               style: textTheme()
//                                   .bodyLarge
//                                   ?.copyWith(fontWeight: FontWeight.w500),
//                             ),
//                           ),
//                           height: isValidation().isError! ? 100.sp : 80.sp,
//                         ),
//                         const SizedBox(height: 16),
//                         SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               InkWell(
//                                   onTap: () {
//                                     oneTimeVM.textEditingController.text = "1,000";
//                                   },
//                                   child: amtChip(context, "+1,000")),
//                               const SizedBox(width: 17),
//                               InkWell(
//                                   onTap: () {
//                                     oneTimeVM.textEditingController.text = "2,000";
//                                   },
//                                   child: amtChip(context, "+2,000")),
//                               const SizedBox(width: 17),
//                               InkWell(
//                                   onTap: () {
//                                     oneTimeVM.textEditingController.text = "5,000";
//                                   },
//                                   child: amtChip(context, "+5,000")),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(height: 35),
//                         if (_selectedTabIndex == 2)
//                           Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 MyText(
//                                   title: ' Select Frequency',
//                                   size: 16.sp,
//                                   color: setColor(
//                                       light: lightTextColor,
//                                       dark: darkTextColor),
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                                 const SizedBox(
//                                   height: 10,
//                                 ),
//                                 SizedBox(
//                                   width: MediaQuery.sizeOf(context).width,
//                                   height: 40,
//                                   child: ListView.builder(
//                                       padding: const EdgeInsets.only(top: 0),
//                                       shrinkWrap: true,
//                                       scrollDirection: Axis.horizontal,
//                                       physics:
//                                           const NeverScrollableScrollPhysics(),
//                                       itemCount: frequencyList.length,
//                                       itemBuilder:
//                                           (BuildContext context, int index) {
//                                         return InkWell(
//                                             onTap: () {
//                                               setState(() {
//                                                 _selectedFrequencyIndex = index;
//                                               });
//                                             },
//                                             child: Padding(
//                                               padding: EdgeInsets.only(
//                                                   left: index == 0 ? 0 : 8.0),
//                                               child: frequencyChip(
//                                                   context,
//                                                   frequencyList[index],
//                                                   _selectedFrequencyIndex ==
//                                                           index
//                                                       ? true
//                                                       : false),
//                                             ));
//                                       }),
//                                 ),
//                                 const SizedBox(height: 13),
//                                 InkWell(
//                                   onTap: () {
//                                     commonDateFilter((String val) {
//                                       setState(() {
//                                         oneTimeVM.sipDobController.text = val;
//                                       });
//                                     }, context, _selectedFrequencyIndex == 1);
//                                   },
//                                   child: SizedBox(
//                                     height: 85,
//                                     child: Stack(
//                                       children: [
//                                         CustomContainerTestField(
//                                           title: "SIP date",
//                                           isEnable: false,
//                                           controller: sipDobController,
//                                           isError: ErrorModel(isError: false),
//                                         ),
//                                         Align(
//                                           alignment: Alignment.centerRight,
//                                           child: Padding(
//                                             padding: const EdgeInsets.only(
//                                                 right: 20.0),
//                                             child: SvgPicture.asset(
//                                                 Assets
//                                                     .packages_mf_flutter_icons_mutual_funds_calendar_svg,
//                                                 colorFilter: ColorFilter.mode(
//                                                     setColor(
//                                                         light:
//                                                             lightPrimaryIconColor,
//                                                         dark:
//                                                             darkPrimaryIconColor),
//                                                     BlendMode.srcIn)),
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ]),
//                         SizedBox(
//                           height: 5,
//                         )
//                       ],
//                     ),
//                   ),
//                 ),
//                 //tabs
//                 Positioned(
//                   top: -10,
//                   child: Stack(
//                     clipBehavior: Clip.none,
//                     alignment: Alignment.topCenter,
//                     children: <Widget>[
//                       DefaultTabController(
//                         length: 3,
//                         child: Container(
//                           height: 40.sp,
//                           decoration: BoxDecoration(boxShadow: [
//                             BoxShadow(
//                                 blurRadius: 16.0,
//                                 offset: const Offset(0, 2),
//                                 color: containerShadow.withOpacity(0.1)),
//                           ]),
//                           child: ClipRRect(
//                             borderRadius: const BorderRadius.only(
//                                 bottomLeft: Radius.circular(12.0),
//                                 bottomRight: Radius.circular(12.0)),
//                             child: Material(
//                               color: setColor(
//                                   light: lightFillBackground,
//                                   dark: darkFillBackground),
//                               child: tab.TabBar(
//                                 controller: tabController,
//                                 isScrollable: true,
//                                 unselectedLabelColor: hintInfotextColor,
//                                 labelColor: buttonColor,
//                                 indicatorSize: TabBarIndicatorSize.tab,
//                                 indicator: UnderlineTabIndicator(
//                                   borderSide: BorderSide(
//                                       width: 2,
//                                       color: setColor(
//                                           light: lightPrimary,
//                                           dark: darkPrimary)),
//                                   insets: EdgeInsets.only(
//                                       left: _selectedTabIndex == 2 ? 10 : 25,
//                                       right: _selectedTabIndex == 2 ? 25 : 10),
//                                 ),
//                                 tabs: [
//                                   Padding(
//                                     padding: const EdgeInsets.only(
//                                         top: 5, left: 25, right: 10, bottom: 5),
//                                     child: Text(
//                                       'One Time',
//                                       style: _selectedTabIndex == 0
//                                           ? textTheme().titleMedium?.copyWith(
//                                               color: setColor(
//                                                   light: lightPrimary,
//                                                   dark: darkPrimary))
//                                           : textTheme().titleSmall?.copyWith(
//                                                 color: setColor(
//                                                     light: lightInActiveColor,
//                                                     dark: darkInActiveColor),
//                                               ),
//                                     ),
//                                   ),
//                                   //commonText(oneTime, nomineeVM.selectedTabIndex == 0 ? true : false)),
//                                   Container(
//                                       width: 5,
//                                       height: 5,
//                                       decoration: BoxDecoration(
//                                           color: disabledCheck,
//                                           shape: BoxShape.circle)),
//                                   Padding(
//                                     padding: const EdgeInsets.only(
//                                         top: 5, left: 10, right: 25, bottom: 5),
//                                     child: Text(
//                                       sip,
//                                       style: _selectedTabIndex == 2
//                                           ? textTheme().titleMedium?.copyWith(
//                                               color: setColor(
//                                                   light: lightPrimary,
//                                                   dark: darkPrimary))
//                                           : textTheme().titleSmall?.copyWith(
//                                               color: setColor(
//                                                   light: lightInActiveColor,
//                                                   dark: darkInActiveColor)),
//                                     ),
//                                   )
//                                 ],
//                                 onTap: (position) {
//                                   setState(() {
//                                     _selectedTabIndex = position;
//                                   });
//                                 },
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         top: 0,
//                         left: -9.8,
//                         child: SizedBox(
//                           height: 10.0,
//                           width: 10.0,
//                           child: CustomPaint(
//                             painter: TrianglePainter(),
//                           ),
//                         ),
//                       ),
//                       Positioned(
//                         right: -9.8,
//                         child: SizedBox(
//                           height: 10.0,
//                           width: 10.0,
//                           child: CustomPaint(
//                             painter: UpsideDownTrianglePainter(),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 25.sp),
//             customRichText(),
//             const SizedBox(height: 140),
//           ],
//         ),
//       ),
//       bottomNavigationBar: _selectedTabIndex == 0
//           ?
//           // (nomineeVM.newNomineeDetailsList).isNotEmpty
//           investButton()
//           // : addNomineeButton()
//           : sIPBottomWidget(size.height, size.width),
//       /*floatingActionButton: isOpen == true
//           ? confirmButton()
//           : Column(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Row(
//                   children: [
//                     const SizedBox(
//                       width: 5,
//                     ),
//                     CustomCheckBox(
//                       borderColor: setColor(light: lightPrimaryIconColor, dark: darkTitleColor),
//                       checkedIconColor: isChecked == true
//                           ? setColor(light: lightPrimaryIconColor, dark: darkTitleColor)
//                           : setColor(light: lightFillBackground, dark: darkFillBackground),
//                       value: isChecked,
//                       onChanged: (bool value) {
//                         debugPrint("==========");
//                         debugPrint(value.toString());
//                         setState(() {
//                           isChecked = value;
//                         });
//                       },
//                     ),
//                     Text("I give consent to my nominee",
//                         style: textTheme()
//                             .bodyMedium
//                             ?.copyWith(color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)))
//                   ],
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
//                   child: InkWell(
//                     onTap: () {
//                       isValidation();
//                       FocusScope.of(context).unfocus();
//                     },
//                     child: confirmButton(),
//                   ),
//                 )
//               ],
//             ),*/
//     );
//   }
//
//   investButton() {
//     return InkWell(
//       key: const ValueKey("invest"),
//       onTap: () {
//         isValidation();
//         FocusScope.of(context).unfocus();
//       },
//       child: Container(
//         height: 55,
//         margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
//         decoration: BoxDecoration(
//             color: setColor(light: lightTitleColor, dark: darkTitleColor),
//             borderRadius: BorderRadius.circular(16)),
//         width: MediaQuery.sizeOf(context).width,
//         //padding: EdgeInsets.only(top: 12,bottom: 12),
//
//         child: Center(
//             child: Text(
//           'Invest',
//           style: textTheme().titleMedium?.copyWith(
//               color: setColor(
//                   light: lightFillBackground, dark: darkFillBackground)),
//         )),
//       ),
//     );
//   }
//
//   Widget customRichText() {
//     return RichText(
//         key: ValueKey('try_return_calculator'),
//         text: TextSpan(
//             text: "Still confused? ",
//             style: textTheme().bodyLarge?.copyWith(
//                 color: setColor(
//                     light: lightBodyTextColor, dark: darkBodyTextColor)),
//             children: [
//           //#0461E5
//           TextSpan(
//               text: "try return calculator",
//               style: textTheme().bodyMedium?.copyWith(
//                   color: setColor(light: lightTitleColor, dark: darkTitleColor),
//                   fontWeight: FontWeight.w500),
//               recognizer: TapGestureRecognizer()
//                 ..onTap = () {
//                   // ommonMutualFundsBottomSheet(context,
//                   //     child: calculator(oneTimeVM),
//                   //     showTitle: false,
//                   //     bgColor: setColor(
//                   //         light: lightCardColor, dark: darkCardColor),
//                   //     padding: EdgeInsets.all(24.sp));
//                 })
//         ]));
//   }
//

//
//
// // class ErrorModel {
// //   ErrorModel({this.isError, this.message});
// //
// //   String? message;
// //   bool? isError;
// // }
