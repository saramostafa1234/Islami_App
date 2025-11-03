import 'package:flutter/cupertino.dart';

class Radio_View extends StatefulWidget {
  const Radio_View({super.key});

  @override
  State<Radio_View> createState() => _Radio_ViewState();
}

class _Radio_ViewState extends State<Radio_View> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Quran",
        style: TextStyle(
            color: Color(0XFF707070),
            fontWeight: FontWeight.bold,
            fontSize: 14),
      ),
    );
    ;
  }
}
