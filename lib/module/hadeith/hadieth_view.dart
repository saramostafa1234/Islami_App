import 'package:flutter/cupertino.dart';

class HadiethView extends StatefulWidget {
  const HadiethView({super.key});

  @override
  State<HadiethView> createState() => _HadiethViewState();
}

class _HadiethViewState extends State<HadiethView> {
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
