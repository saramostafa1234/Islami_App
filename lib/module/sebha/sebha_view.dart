import 'package:flutter/cupertino.dart';

class SebhaView extends StatefulWidget {
  const SebhaView({super.key});

  @override
  State<SebhaView> createState() => _SebhaViewState();
}

class _SebhaViewState extends State<SebhaView> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Sebha",
        style: TextStyle(
            color: Color(0XFF707070),
            fontWeight: FontWeight.bold,
            fontSize: 14),
      ),
    );
  }
}
