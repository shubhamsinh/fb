import 'package:flutter/material.dart';

class ChartDataPoint {
  final String x;
  final double y;
  ChartDataPoint(this.x, this.y);
}

PieModel pieModel = PieModel(
  chartTitle: "",
  xAxisTitle: "",
  yAxisTitle: "",
  pieChartData: [],
);

class PieModel {
  ScrollController scrollController = ScrollController();
  String chartTitle, xAxisTitle, yAxisTitle;
  String valueSuffix, valuePrefix;
  double totalValueInCenter;
  List<PieChartDataModel> pieChartData;
  PieModel({
    required this.chartTitle,
    required this.xAxisTitle,
    required this.yAxisTitle,
    required this.pieChartData,
    this.valueSuffix = '',
    this.valuePrefix = '',
    this.totalValueInCenter = 0,
  });
}

class PieChartDataModel {
  String x;
  double y;
  String color;
  double? value;
  PieChartDataModel({
    required this.x,
    required this.y,
    required this.color,
    this.value,
  });
}
