import 'package:flutter/material.dart';
import 'package:islami_app_final/module/quran/widget/quran_details_view.dart';
import 'package:islami_app_final/module/quran/widget/sura_title_widget.dart';

class Quran_view extends StatefulWidget {
  const Quran_view({super.key});

  @override
  State<Quran_view> createState() => _Quran_viewState();
}

class _Quran_viewState extends State<Quran_view> {
  List<String> suraName = [
    "الفاتحه",
    "البقرة",
    "آل عمران",
    "النساء",
    "المائدة",
    "الأنعام",
    "الأعراف",
    "الأنفال",
    "التوبة",
    "يونس",
    "هود",
    "يوسف",
    "الرعد",
    "إبراهيم",
    "الحجر",
    "النحل",
    "الإسراء",
    "الكهف",
    "مريم",
    "طه",
    "الأنبياء",
    "الحج",
    "المؤمنون",
    "النّور",
    "الفرقان",
    "الشعراء",
    "النّمل",
    "القصص",
    "العنكبوت",
    "الرّوم",
    "لقمان",
    "السجدة",
    "الأحزاب",
    "سبأ",
    "فاطر",
    "يس",
    "الصافات",
    "ص",
    "الزمر",
    "غافر",
    "فصّلت",
    "الشورى",
    "الزخرف",
    "الدّخان",
    "الجاثية",
    "الأحقاف",
    "محمد",
    "الفتح",
    "الحجرات",
    "ق",
    "الذاريات",
    "الطور",
    "النجم",
    "القمر",
    "الرحمن",
    "الواقعة",
    "الحديد",
    "المجادلة",
    "الحشر",
    "الممتحنة",
    "الصف",
    "الجمعة",
    "المنافقون",
    "التغابن",
    "الطلاق",
    "التحريم",
    "الملك",
    "القلم",
    "الحاقة",
    "المعارج",
    "نوح",
    "الجن",
    "المزّمّل",
    "المدّثر",
    "القيامة",
    "الإنسان",
    "المرسلات",
    "النبأ",
    "النازعات",
    "عبس",
    "التكوير",
    "الإنفطار",
    "المطفّفين",
    "الإنشقاق",
    "البروج",
    "الطارق",
    "الأعلى",
    "الغاشية",
    "الفجر",
    "البلد",
    "الشمس",
    "الليل",
    "الضحى",
    "الشرح",
    "التين",
    "العلق",
    "القدر",
    "البينة",
    "الزلزلة",
    "العاديات",
    "القارعة",
    "التكاثر",
    "العصر",
    "الهمزة",
    "الفيل",
    "قريش",
    "الماعون",
    "الكوثر",
    "الكافرون",
    "النصر",
    "المسد",
    "الإخلاص",
    "الفلق",
    "الناس"
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Column(
      children: [
        Image.asset(
          "assets/images/quran_header_icn.png",
          scale: 4,
        ),
        Divider(),
        Row(
          children: [
            Expanded(
                child: Text(
              "رقم السوره",
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            )),
            SizedBox(height: 35, child: VerticalDivider()),
            Expanded(
                child: Text(
              "اسم السوره",
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            )),
          ],
        ),
        Divider(),
        Expanded(
            child: ListView.builder(
          itemBuilder: (context, index) => InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  QuranDetailsView.routeName,
                  arguments: suraData(
                      suraname: suraName[index],
                      suranumber: (index + 1).toString()),
                );
              },
              child: SuraTitle(
                data: suraData(
                    suraname: suraName[index],
                    suranumber: (index + 1).toString()),
              )),
        ))
      ],
    );
  }
}

class suraData {
  final String suraname;
  final String suranumber;

  suraData({required this.suraname, required this.suranumber});
}
