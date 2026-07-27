import 'package:go_router/go_router.dart';
import 'package:taskat/core/routing/routs.dart';
import 'package:taskat/features/auth/screen/login_screen.dart';
import 'package:taskat/features/home/screen/home_screen.dart';
import 'package:taskat/features/splash/splash_screen.dart';

class AppRouter {
    static List <GoRoute> routes = [
      GoRoute (path :Routs.splashScreen,
      builder : (context,state)=> SplashScreen(),
      ),
      GoRoute (path :Routs.loginScreen,
      builder : (context,state)=> LoginScreen(),
      ),
      GoRoute (path :Routs.signupScreen,
      builder : (context,state)=> LoginScreen(),
      ),
      GoRoute (path :Routs.homeScreen,
      builder : (context,state)=> HomeScreen(),
      ),
    ];

    static GoRouter appRouter = GoRouter (routes: routes);
}