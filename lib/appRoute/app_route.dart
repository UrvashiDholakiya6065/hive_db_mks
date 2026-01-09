import 'package:go_router/go_router.dart';
import 'package:hive_db/authScreens/login_screen.dart';
import 'package:hive_db/authScreens/signup_screen.dart';
import 'package:hive_db/mainScreens/add_user_data.dart';
import 'package:hive_db/mainScreens/home_screen.dart';

import '../authScreens/otp_screen.dart';
import '../mainScreens/profile_screen.dart';

final GoRouter appRoute=GoRouter(
    initialLocation: '/LoginScreen',
    routes: [
  GoRoute(path: '/HomeScreen',builder: (context,state)=>HomeScreen()),
  GoRoute(path: '/LoginScreen',builder: (context,state)=>LoginScreen()),
  GoRoute(path: '/SignupScreen',builder: (context,state)=>SignupScreen()),
  GoRoute(path: '/ProfileScreen',builder: (context,state)=>ProfileScreen()),
  GoRoute(path: '/OtpScreen',builder: (context,state)=>OtpScreen()),
  GoRoute(path: '/AddUserData',builder: (context,state){
    final extra = state.extra as Map<String, dynamic>?;
    return AddUserData(
      index: extra?['index'],
    );
  }),
]);