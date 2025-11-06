import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:islami_app_final/module/hadeith/hadith_details_view.dart';

class HadiethView extends StatefulWidget {
  List<HadithData> hadithDataList = [];

  HadiethView({super.key});

  @override
  State<HadiethView> createState() => _HadiethViewState();
}

class _HadiethViewState extends State<HadiethView> {
  List<HadithData> hadithDataList = [];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    if (hadithDataList.isEmpty) loadHadithData();
    return Column(
      children: [
        Image.asset(
          "assets/images/hadith_header.png",
          scale: 3,
        ),
        Divider(),
        Text(
          "الاحاديث",
          style: theme.textTheme.titleMedium,
        ),
        Divider(),
        Expanded(
          child: ListView.builder(
            itemBuilder: (context, index) {
              return Bounceable(
                onTap: () {
                  Navigator.pushNamed(context, HadithDetailsView.routeName,
                      arguments: hadithDataList[index]);
                },
                child: Text(
                  hadithDataList[index].title,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium!.copyWith(height: 1.9),
                ),
              );
            },
            itemCount: hadithDataList.length,
          ),
        ),
      ],
    );
  }

  Future<void> loadHadithData() async {
    String content = await rootBundle.loadString("assets/files/ahadeth.txt");
    List<String> allHadithDataList = content.split("#");
    for (int i = 0; i < allHadithDataList.length; i++) {
      String singleHadithData = allHadithDataList[i].trim();
      int indexLength = singleHadithData.indexOf("\n");
      String title = singleHadithData.substring(0, indexLength);
      String bodycontent = singleHadithData.substring(indexLength + 1);
      HadithData hadithdata =
          HadithData(title: title, bodyContent: bodycontent);
      setState(() {});
      hadithDataList.add(hadithdata);
    }
  }
}

class HadithData {
  final String title;
  final String bodyContent;

  HadithData({required this.title, required this.bodyContent});
}
