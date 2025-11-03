import 'package:flutter/cupertino.dart';

class Quran_view extends StatefulWidget {
  const Quran_view({super.key});

  @override
  State<Quran_view> createState() => _Quran_viewState();
}

class _Quran_viewState extends State<Quran_view> {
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
  }
}
