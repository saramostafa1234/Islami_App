import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app_final/module/quran/quran_view.dart';

class QuranDetailsView extends StatefulWidget {
  static const String routeName = "QuranDetails";

  const QuranDetailsView({super.key});

  @override
  State<QuranDetailsView> createState() => _QuranDetailsViewState();
}

class _QuranDetailsViewState extends State<QuranDetailsView> {
  @override
  Widget build(BuildContext context) {
    var data = ModalRoute.of(context)?.settings.arguments as suraData;

    var theme = Theme.of(context);
    if (versesLisit.isEmpty) loadQuran(data.suranumber);
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(
        "assets/images/backgrond.png",
      ))),
      child: Scaffold(
          appBar: AppBar(
            title: Text(
              "اسلامي",
              style: theme.textTheme.bodyLarge,
            ),
          ),
          body: Container(
            margin: EdgeInsets.only(top: 10, left: 30, right: 30, bottom: 80),
            padding: EdgeInsets.only(top: 10, left: 30, right: 30, bottom: 80),
            decoration: BoxDecoration(
              color: Color(0xFFF8F8F8).withOpacity(0.7),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      " سورة${data.suraname}",
                      style: theme.textTheme.bodyLarge,
                    ),
                    SizedBox(
                      width: 20,
                    ),
                    Icon(
                      Icons.play_circle,
                      size: 30,
                    )
                  ],
                ),
                Divider(),
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "{${index + 1}}${versesLisit[index]}",
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    itemCount: versesLisit.length,
                  ),
                )
              ],
            ),
          )),
    );
  }

  List<String> versesLisit = [];

  Future<void> loadQuran(String suraNumber) async {
    String content =
        await rootBundle.loadString("assets/files/$suraNumber.txt");
    versesLisit = content.split("\n");
    setState(() {});
  }
}
