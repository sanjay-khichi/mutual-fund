import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mf_flutter/assets.dart';
import 'package:mf_flutter/main.dart';
import 'package:mf_flutter/presentation/common/colors.dart';
import 'package:mf_flutter/presentation/common/themes.dart';
import 'package:mf_flutter/presentation/utils/navigation.dart';


class NoInternetConnectionPage extends StatefulWidget {
  const NoInternetConnectionPage({Key? key}) : super(key: key);

  @override
  State<NoInternetConnectionPage> createState() => _NoInternetConnectionPageState();
}

class _NoInternetConnectionPageState extends State<NoInternetConnectionPage> {
  bool _isLoading = false;
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: setColor(light: lightScaffoldBackground, dark: darkScaffoldBackground),
        body: Padding(
          padding:  EdgeInsets.only(left: 26.sp,right: 26.sp,bottom: 20.sp),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Spacer(),
              Stack(
                children: [
                  Image.asset(Assets.packages_mf_flutter_icons_no_internet_connection_png,width: 165.sp,height: 187.sp,),
                  // Positioned(
                  //   top: 60,
                  //   left: 60,
                  //   child: Visibility(
                  //     visible:_isLoading,
                  //     child: CircularProgressIndicator(
                  //     valueColor: AlwaysStoppedAnimation<Color>(
                  //         setColor(light: lightPrimary, dark: darkPrimary)
                  //     ),
                  //   ),),
                  // )
                ],
              ),
               SizedBox(height: 79.sp,),
              Text("Network Error :(",style: textTheme().titleLarge?.copyWith(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w800,
                  color: setColor(light: lightTextColor, dark: darkTextColor))),
               SizedBox(height: 14.sp,),
              //SvgPicture.asset(Assets.packages_mf_flutter_icons_vertical_error_svg),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 14.sp),
                child: Text("We’ve encountered a network error. Please try again to continue.",
                    style: textTheme().titleSmall?.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: setColor(light: lightBodyTextColor, dark: darkBodyTextColor)),textAlign: TextAlign.center,),
              ),
               SizedBox(height: 40.sp,),
              GestureDetector(
                onTap: () {
                  setState(() {
                    print("---------------");
                    _isLoading = true;
                  });

                  Future.delayed(Duration(seconds: 2), () {
                    setState(() {
                      _isLoading = false;
                    });
                  });
                },
                child: Container(
                  height: 43.sp,
                  decoration: BoxDecoration(
                      color: setColor(light: lightTitleColor, dark: darkTitleColor),
                      borderRadius: BorderRadius.circular(16.sp)),
                  width: MediaQuery.sizeOf(context).width,
                  child: Center(
                      child: _isLoading ? CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                            setColor(light: lightPrimary, dark: darkPrimary)
                        ),
                      ) :Text("retry",
                          style: textTheme().titleMedium?.copyWith(
                            fontSize: 14.sp,
                              fontWeight: FontWeight.w500,
                              color: setColor(
                                  light: lightFillBackground, dark: darkFillCTA)))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

 /* void retryConnectivity() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult != ConnectivityResult.none) {
      CustomNavigation.pushAndRemoveUntil(NavigationScreen(navigate: response));
    }
  }*/
}
