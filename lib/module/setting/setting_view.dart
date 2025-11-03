import 'package:flutter/cupertino.dart';

class SettingView extends StatefulWidget {
  const SettingView({super.key});

  @override
  State<SettingView> createState() => _SettingViewState();
}

class _SettingViewState extends State<SettingView> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Setting",
        style: TextStyle(
            color: Color(0XFF707070),
            fontWeight: FontWeight.bold,
            fontSize: 14),
      ),
    );
  }
}
