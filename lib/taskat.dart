import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskat/core/routing/approuter.dart';

class Taskat extends StatelessWidget {
  const Taskat({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyLocalization(
      supportedLocales: [
        Locale('en'),
        Locale('ar'),
      ], path: 'assets/translation/',
      fallbackLocale:const Locale('en'),
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale:context.locale,
            routerConfig: AppRouter.appRouter,
          );
        },
      ),
    );
  }
}