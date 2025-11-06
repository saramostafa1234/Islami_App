import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami_app_final/module/Radio/radio_view.dart';
import 'package:islami_app_final/module/hadeith/hadieth_view.dart';
import 'package:islami_app_final/module/quran/quran_view.dart';
import 'package:islami_app_final/module/sebha/sebha_view.dart';
import 'package:islami_app_final/module/setting/setting_view.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  static const String routeName = "Layout";

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int SelectedIndex = 0;
  List<Widget> screenList = [
    Quran_view(),
    HadiethView(),
    SebhaView(),
    Radio_View(),
    SettingView(),
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var lang = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage("assets/images/backgrond.png"),
              fit: BoxFit.cover)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(lang.islami),
        ),
        body: screenList[SelectedIndex],
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: SelectedIndex,
            onTap: (index) {
              setState(() {
                SelectedIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: ImageIcon(AssetImage("assets/icons/quran (1).png")),
                label: lang.quran,
              ),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage("assets/icons/hadeith.png")),
                  label: lang.hadith),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage("assets/icons/sebha_blue.png")),
                  label: lang.tasbeh),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage("assets/icons/radio.png")),
                  label: lang.radio),
              BottomNavigationBarItem(
                  icon: ImageIcon(AssetImage("assets/icons/setting.png")),
                  label: lang.setting),
            ]),
      ),
    );
  }
}
