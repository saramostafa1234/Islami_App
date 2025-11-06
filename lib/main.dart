import 'package:flutter/material.dart';
import 'package:islami_app_final/core/Theme/appliction_theme_manger.dart';
import 'package:islami_app_final/layout/layout_view.dart';
import 'package:islami_app_final/module/hadeith/hadith_details_view.dart';
import 'package:islami_app_final/module/quran/widget/quran_details_view.dart';
import 'package:islami_app_final/module/splash/spalsh_view.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ApplictionThemeManger.lightTheme,
      title: 'islamiApp',
      locale: Locale('ar'),
      debugShowCheckedModeBanner: false,
      initialRoute: Splash_View.routeName,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routes: {
        Splash_View.routeName: (context) => Splash_View(),
        LayoutView.routeName: (context) => LayoutView(),
        QuranDetailsView.routeName: (context) => QuranDetailsView(),
        HadithDetailsView.routeName: (context) => HadithDetailsView(),
      },
    );
  }
}
