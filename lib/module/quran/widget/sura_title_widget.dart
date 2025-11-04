import 'package:flutter/material.dart';
import 'package:islami_app_final/module/quran/quran_view.dart';

class SuraTitle extends StatelessWidget {
  final suraData data;

  SuraTitle({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
            child: Text(
          data.suranumber,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        )),
        SizedBox(height: 35, child: VerticalDivider()),
        Expanded(
            child: Text(
          data.suraname,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        )),
      ],
    );
  }
}
