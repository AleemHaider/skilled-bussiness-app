import 'package:charts_flutter/flutter.dart' as charts;
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class BarChart extends StatelessWidget {
  BarChart({Key? key}) : super(key: key);
  final List<BarChartModel> data = [
    BarChartModel(
      year: "Ui Design",
      financial: 250,
      color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    ),
    BarChartModel(
      year: "Programming",
      financial: 300,
      color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    ),
    BarChartModel(
      year: "Engineering",
      financial: 100,
      color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    ),
    BarChartModel(
      year: "Physics",
      financial: 450,
      color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    ),
    BarChartModel(
      year: "Maths",
      financial: 230,
      color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    ),
    BarChartModel(
      year: "IT",
      financial: 300,
      color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    ),
    // BarChartModel(
    //   year: "2020",
    //   financial: 400,
    //   color: charts.ColorUtil.fromDartColor(Color(0xff6095E0)),
    // ),
  ];

  @override
  Widget build(BuildContext context) {
    List<charts.Series<BarChartModel, String>> series = [
      charts.Series(
        id: "financial",
        data: data,
        domainFn: (BarChartModel series, _) => series.year,
        measureFn: (BarChartModel series, _) => series.financial,
        colorFn: (BarChartModel series, _) => series.color,
      ),
    ];

    return charts.BarChart(
      series,
      animate: true,
      domainAxis: charts.OrdinalAxisSpec(
        renderSpec: charts.SmallTickRendererSpec(
          labelCollisionRotation: -90,
          labelCollisionOffsetFromAxisPx: 85,
        ),
      ),
    );
  }
}

class BarChartModel {
  String year;
  int financial;
  final charts.Color color;

  BarChartModel({
    required this.year,
    required this.financial,
    required this.color,
  });
}
