import 'package:flutter/material.dart';
import 'package:islami_app_final/module/hadeith/hadieth_view.dart';

class HadithDetailsView extends StatelessWidget {
  static const String routeName = "HadithDetailsview";

  const HadithDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    var data = ModalRoute.of(context)?.settings.arguments as HadithData;

    var theme = Theme.of(context);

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
                Text(
                  data.title,
                  style: theme.textTheme.bodyLarge,
                ),
                Divider(),
                Expanded(
                  child: ListView.builder(
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        data.bodyContent,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    itemCount: 1,
                  ),
                )
              ],
            ),
          )),
    );
  }
}
