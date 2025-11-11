
import 'package:food_fox/View/CategoryScreen/category-screen.dart';
import 'package:food_fox/View/SubscriptionScreen/subscription-screen.dart';
import 'package:get/get.dart';

import '../View/HomeScreen/TrendingRestaurant/trending-restuarants.dart';
import '../View/OnBoardingScreen/onboardingscreens.dart';
import '../View/WelcomeScreen/welcome-screen.dart';
import '../View/splash-screen.dart';




class AppRoutes {
  static const String splash = '/';
  static const String onBoaringscreen = '/onboardingscreen';
  static const String welcomescreen = '/welcomescreen';
  static const String authscreen = '/authscreen';
  static const String forgetpassword = '/forgetpassword';
  static const String verifyaccount = '/verifyaccount';
  static const String createnewpassword = '/createnewpassword';
  static const String home = '/home';
  static const String bottomnavbar = '/bottomnavbar';
  static const String trendingrestuarants = '/trendingrestuarants';
  static const String categoryscreen = '/categoryscreen';
  static const String subscriptionscreen = '/subscriptionscreen';
  static const String placeabet = '/placeabet';
  static const String bethistory = '/bethistory';
  static const String placeabet2 = '/placeabet2';
  static const String notificationscreen = '/notificationscreen';
  static const String profilescreen = '/profilescreen';
  static const String myaccount = '/myaccount';
  static const String addcreidtcard = '/addcreditcard';
  static const String aboutapp = '/aboutapp';
  static const String helpandsupport = '/heloandsupport';
  static const String coinscreen = '/coinscreen';
  static const String livescore = '/livescore';
  static const String matchDetail = '/matchDetail';
  static const String bulletindeep = '/bulletindeep';
  // static const String totalDrivers = '/totaldrivers';
  // static const String bottomnavbar = '/bottomnavbar';
  // static const String userinfoscreen = '/userinfoscreen';
  // static const String providerinfo = '/providerinfo';
  // static const String driverinfo = '/driveinfo';
  // static const String uploadabout = '/uploadabout';
  // static const String uploadtemrcondition = '/uploadtemrcondition';

  static final List<GetPage> pages = [
    GetPage(name: splash, page: () => SplashScreen()),
     GetPage(name: onBoaringscreen, page: () => OnBoardingScreen()),
    GetPage(name: welcomescreen, page: () => WelcomeScreen()),
     GetPage(name: trendingrestuarants, page: () => AllRestaurantsScreen()),
     GetPage(name: categoryscreen, page: () => CategoriesScreen()),
 //    GetPage(name: subscriptionscreen, page: () => SubscriptionPlanScreen()),
    // GetPage(name: createnewpassword, page: () => Createnewpassword()),
    // GetPage(name: home, page: () => HomeScreen()),
    // GetPage(name: bottomnavbar, page: () => CustomBottomNavBar()),
    // GetPage(name: predictionscreen, page: () => Predictionscreen()),
    // GetPage(name: gopremium, page: () => GoPremiumScreen()),
    // GetPage(name: bulletin, page: () => BulletinScreen()),
    // //GetPage(name: placeabet, page: () => PlaceBetScreen()),
    // GetPage(name: bethistory, page: () => BetHistoryScreen()),
    // GetPage(name: placeabet2, page: () => PlaceBetScreen2()),
    // GetPage(name: notificationscreen, page: () => NotificationScreen()),
    // GetPage(name: profilescreen, page: () => ProfileScreen()),
    // GetPage(name: myaccount, page: () => MyAccount()),
    // GetPage(name: addcreidtcard, page: () => AddCreditCardScreen()),
    // GetPage(name: aboutapp, page: () => AboutAppScreen()),
    // GetPage(name: helpandsupport, page: () => HelpandSupport()),
    // GetPage(name: coinscreen, page: () => CoinRewardScreen()),
    // GetPage(name: livescore, page: () => LeagueScreen()),
    // GetPage(
    //   name: matchDetail,
    //   page: () {
    //     final args = Get.arguments as Map<String, dynamic>;
    //     return MatchDetailScreen(matchData: args['matchData']);
    //   },
    // ),
    // GetPage(name: bottomnavbar, page: () => BottomW()),
    // GetPage(name: totalDrivers, page: () => Totaldrivers()),
    // GetPage(name: userinfoscreen, page: () => InfoBookingsScreen()),
    // GetPage(name: providerinfo, page: () => ProviderInfoScreen()),
    // GetPage(name: driverinfo, page: () => DriverInfoScreen()),
    // GetPage(name: uploadabout, page: () => uploadaboutus()),
    // GetPage(name: uploadtemrcondition, page: () => uploadTermsandCondtions()),

  ];
}




