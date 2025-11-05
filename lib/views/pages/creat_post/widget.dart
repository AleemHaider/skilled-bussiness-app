import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:skilled_business/utils/app_colors.dart';

Widget elevatedButton({text, Function? onpress}) {
  return ElevatedButton(
    style: ButtonStyle(
      backgroundColor: MaterialStateProperty.all<Color>(primaryColor),
    ),
    onPressed: () {
      onpress!();
    },
    child: Text(
      text,
      style: GoogleFonts.manrope(
        fontSize: 16,
        color: Colors.black,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

Widget myText({text, style, textAlign}) {
  return Text(
    text,
    style: style,
    textAlign: textAlign,
    overflow: TextOverflow.visible,
  );
}

Widget _buildChip(String label, Color color) {
  return Chip(
    labelPadding: EdgeInsets.all(4),
    label: Text(
      label,
      style: TextStyle(
        color: Colors.black,
      ),
    ),
    backgroundColor: color,
    padding: EdgeInsets.all(8.0),
  );
}

chipList() {
  return Wrap(
    spacing: 14,
    runSpacing: 4.0,
    children: <Widget>[
      _buildChip('UX/ Design', indicatorColorr),
      _buildChip('Skillshare', indicatorColorr),
      _buildChip('Udemy', indicatorColorr),
      _buildChip('Best career for me', indicatorColorr),
      _buildChip('2022 Career trends', indicatorColorr),
    ],
  );
}
