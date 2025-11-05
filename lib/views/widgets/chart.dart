import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LineChartSample2 extends StatefulWidget {
  LineChartSample2({Key? key, this.spots}) : super(key: key);
  List<FlSpot>? spots;

  @override
  _LineChartSample2State createState() => _LineChartSample2State();
}

class _LineChartSample2State extends State<LineChartSample2> {
  List<Color> gradientColors = [
    Color.fromARGB(255, 191, 210, 240).withOpacity(0.54),
    Color.fromARGB(255, 191, 210, 240).withOpacity(0.54),
    Color.fromARGB(255, 191, 210, 240).withOpacity(0.54),
  ];

  bool showAvg = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Container(
          width: Get.width,
          margin: EdgeInsets.only(top: Get.height * 0.02),
          child: LineChart(
            mainData(spots: widget.spots),
          ),
        ),
      ],
    );
  }

  LineChartData mainData({List<FlSpot>? spots}) {
    return LineChartData(
      lineTouchData: LineTouchData(
        enabled: true,
        touchTooltipData: LineTouchTooltipData(
          tooltipBgColor: Color(0xff333943),
          showOnTopOfTheChartBoxArea: true,
          tooltipRoundedRadius: 8,
          fitInsideVertically: true,
          fitInsideHorizontally: true,
          tooltipPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
        ),
      ),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        horizontalInterval: 1,
        verticalInterval: 1,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: Color(0xffE8E9EA),
            strokeWidth: 1,
          );
        },
        getDrawingVerticalLine: (value) {
          return FlLine(
            color: Colors.transparent,
            strokeWidth: 0.5,
          );
        },
      ),
      titlesData: FlTitlesData(
        // show: true,
        rightTitles: SideTitles(showTitles: false),
        topTitles: SideTitles(showTitles: false),
        bottomTitles: SideTitles(
          showTitles: true,
          reservedSize: 18,
          interval: 1,
          getTextStyles: (context, value) => const TextStyle(
              color: Color(0xff8D9196),
              fontWeight: FontWeight.w500,
              fontSize: 13),
          getTitles: (value) {
            switch (value.toInt()) {
              case 0:
                return 'Sat';
              case 2:
                return 'Sun';
              case 4:
                return 'Mon';
              case 6:
                return 'Tue';
              case 8:
                return 'Wed';
              case 10:
                return 'Thu';
              case 12:
                return 'Fri';
            }
            return '';
          },
          margin: 4,
        ),
        leftTitles: SideTitles(
          showTitles: true,
          interval: 1,
          getTextStyles: (context, value) => const TextStyle(
            color: Color(0xff8D9196),
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
          getTitles: (value) {
            switch (value.toInt()) {
              case 0:
                return '0';
              case 1:
                return '25k';
              case 2:
                return '50k';
              case 3:
                return '75k';
              case 4:
                return '100k';
            }
            return '';
          },
          reservedSize: 28,
          margin: 6.0,
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border(
          top:
              BorderSide(width: 0.0, color: Color.fromARGB(255, 230, 236, 241)),
          left:
              BorderSide(width: 0.0, color: Color.fromARGB(255, 245, 247, 248)),
        ),
      ),
      minX: 0,
      maxX: 13,
      minY: 0,
      maxY: 5,
      lineBarsData: [
        LineChartBarData(
          curveSmoothness: 0.1,
          spots: spots,
          isCurved: true,
          colors: [
            Color(0xff4890E0),
          ],
          barWidth: 3.5,
          isStrokeCapRound: false,
          dotData: FlDotData(
            show: false,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradientFrom: Offset(0, 0),
            gradientTo: Offset(0, 1),
            colors: [
              Color(0xff0E6EFE).withOpacity(0.54),
              Color(0xffC4C4C4).withOpacity(0.10),
              Color(0xff0E6EFE).withOpacity(0.0)
            ],
          ),
        ),
      ],
    );
  }

  // LineChartData avgData() {
  //   return LineChartData(
  //     lineTouchData: LineTouchData(enabled: false),
  //     // gridData: FlGridData(
  //     //   show: true,
  //     //   drawHorizontalLine: true,
  //     //   verticalInterval: 1,
  //     //   horizontalInterval: 1,
  //     //   getDrawingVerticalLine: (value) {
  //     //     return FlLine(
  //     //       color: Color.fromARGB(255, 5, 113, 201),
  //     //       strokeWidth: 1,
  //     //     );
  //     //   },
  //     //   getDrawingHorizontalLine: (value) {
  //     //     return FlLine(
  //     //       color: Color.fromARGB(255, 226, 152, 13),
  //     //       strokeWidth: 1,
  //     //     );
  //     //   },
  //     // ),
  //     titlesData: FlTitlesData(
  //       show: true,
  //       bottomTitles: SideTitles(
  //         showTitles: true,
  //         reservedSize: 22,
  //         getTextStyles: (context, value) => const TextStyle(
  //             color: Color(0xff68737d),
  //             fontWeight: FontWeight.bold,
  //             fontSize: 16),
  //         getTitles: (value) {
  //           switch (value.toInt()) {
  //             case 2:
  //               return 'MAR';
  //             case 5:
  //               return 'JUN';
  //             case 8:
  //               return 'SEP';
  //           }
  //           return '';
  //         },
  //         margin: 8,
  //         interval: 1,
  //       ),
  //       leftTitles: SideTitles(
  //         showTitles: true,
  //         getTextStyles: (context, value) => const TextStyle(
  //           color: Color(0xff67727d),
  //           fontWeight: FontWeight.bold,
  //           fontSize: 15,
  //         ),
  //         getTitles: (value) {
  //           switch (value.toInt()) {
  //             case 1:
  //               return '10k';
  //             case 3:
  //               return '30k';
  //             case 5:
  //               return '50k';
  //           }
  //           return '';
  //         },
  //         reservedSize: 32,
  //         interval: 1,
  //         margin: 12,
  //       ),
  //       topTitles: SideTitles(showTitles: false),
  //       rightTitles: SideTitles(showTitles: false),
  //     ),
  //     // borderData: FlBorderData(
  //     //     show: true,
  //     //     // border: Border.all(color: const Color(0xff37434d), width: 1)
  //     //     ),
  //     minX: 0,
  //     maxX: 11,
  //     minY: 0,
  //     maxY: 6,
  //     lineBarsData: [
  //       LineChartBarData(
  //         spots: const [
  //           FlSpot(0, 3.44),
  //           FlSpot(2.6, 3.44),
  //           FlSpot(4.9, 3.44),
  //           FlSpot(6.8, 3.44),
  //           FlSpot(8, 3.44),
  //           FlSpot(9.5, 3.44),
  //           FlSpot(11, 3.44),
  //         ],
  //         isCurved: true,
  //         colors: [
  //           ColorTween(begin: gradientColors[0], end: gradientColors[2])
  //               .lerp(0.2)!,
  //           ColorTween(begin: gradientColors[0], end: gradientColors[1])
  //               .lerp(0.2)!,
  //         ],
  //         barWidth: 5,
  //         isStrokeCapRound: true,
  //         dotData: FlDotData(
  //           show: false,
  //         ),
  //         belowBarData: BarAreaData(show: true, colors: [
  //           ColorTween(begin: gradientColors[0], end: gradientColors[1])
  //               .lerp(0.2)!
  //               .withOpacity(0.1),
  //           ColorTween(begin: gradientColors[0], end: gradientColors[1])
  //               .lerp(0.2)!
  //               .withOpacity(0.1),
  //         ]),
  //       ),
  //     ],
  //   );
  // }

}
