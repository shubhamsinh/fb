import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/features/dashboard/data/models/chart_data_points.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_core/theme.dart';

class ColumnVsSplineGraphModel {
  ScrollController scrollController = ScrollController();
  List<CvsModel> dynamicGraphLists = [];
  final String xTitle;
  final bool tooltipEnable;
  ColumnVsSplineGraphModel({
    required this.dynamicGraphLists,
    required this.xTitle,
    required this.tooltipEnable,
  });
}

class CvsModel {
  String xAxis;
  List<double> seriesData;
  List<String> seriesType;
  final List<String> yTitle;
  final List<String> name;
  final List<Color> color;
  final List<String> valueSuffix;
  final List<String> valuePrefix;

  CvsModel({
    required this.xAxis,
    required this.seriesData,
    required this.seriesType,
    required this.yTitle,
    required this.name,
    required this.color,
    required this.valueSuffix,
    required this.valuePrefix,
  });
}

SizedBox graphNoDataToDisplayWidget({
  double height = 350,
  String noDataText = "No Data To Display",
}) {
  return SizedBox(
    width: double.infinity,
    height: height,
    child: Center(
      child: Text(noDataText, style: TextStyle(color: AppColors.textColor)),
    ),
  );
}

Widget columnVsSplineWidget({
  required ColumnVsSplineGraphModel columnVsSplineData,
  double? minYValueSpline,
  double? height,
  Function(int index)? onColumnTap,
}) {
  List<CvsModel> graphDataList = columnVsSplineData.dynamicGraphLists;
  double total = 0;
  for (int i = 0; i < graphDataList.length; i++) {
    for (int j = 0; j < graphDataList[i].seriesData.length; j++) {
      total = total + graphDataList[i].seriesData[j];
      //ydata = graphDataList[i].
    }
  }
  if (total == 0) {
    return graphNoDataToDisplayWidget();
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        // height: 450,
        height:
            height ?? (380 + ((graphDataList[0].seriesData.length * 20) / 2)),
        child: SfTheme(
          data: SfThemeData(brightness: Brightness.light),
          child: SfCartesianChart(
            key: UniqueKey(),
            plotAreaBorderWidth: 0,
            tooltipBehavior: TooltipBehavior(
              enable: columnVsSplineData.tooltipEnable,
              builder: (data, point, series, pointIndex, seriesIndex) {
                final CvsModel cvsModel = graphDataList[pointIndex];
                final String valuePrefix = cvsModel.valuePrefix[seriesIndex];
                final String valueSuffix = cvsModel.valueSuffix[seriesIndex];
                final String seriesName = graphDataList[0].name[seriesIndex];
                // final String yValue = formatDoubleValue(
                //     doubleValue: cvsModel.seriesData[seriesIndex],
                //     prefix: valuePrefix,
                //     suffixpara: valueSuffix);
                final String yValue =
                    cvsModel.seriesData[seriesIndex].toString();
                final String xValue = cvsModel.xAxis;
                print("pointIndex: $pointIndex");
                print("pointIndex: ${graphDataList[pointIndex].seriesData}");
                print("seriesIndex: $seriesIndex");
                print("seriesIndex: $seriesIndex");
                return TooltipWidget(
                  seriesName: seriesName,
                  xValue: xValue,
                  valuePrefix: valuePrefix,
                  yValue: yValue,
                  valueSuffix: valueSuffix,
                );
              },
            ),
            enableAxisAnimation: false,
            zoomPanBehavior: ZoomPanBehavior(enablePanning: true),
            legend: const Legend(
              isVisible: true,
              position: LegendPosition.bottom,
              shouldAlwaysShowScrollbar: true,
            ),
            primaryXAxis: CategoryAxis(
              borderWidth: 3,
              borderColor: Colors.white.withOpacity(0),
              axisBorderType: AxisBorderType.withoutTopAndBottom,
              initialVisibleMinimum: -1,
              interval: 1,
              initialVisibleMaximum: 2.5,
              // initialVisibleMaximum: SessionVariable.isTablet ? null : 2.5,
              labelIntersectAction: AxisLabelIntersectAction.trim,
              majorGridLines: const MajorGridLines(width: 0),
              majorTickLines: const MajorTickLines(size: 0),
              title: AxisTitle(text: columnVsSplineData.xTitle),
            ),
            primaryYAxis: NumericAxis(
              title: AxisTitle(text: graphDataList[0].yTitle[0]),
              // autoScrollingMode: AutoScrollingMode.end,
              axisLine: const AxisLine(width: 0),
              numberFormat: NumberFormat.compactCurrency(
                symbol: '',
                locale: 'en_US',
              ),
              labelIntersectAction: AxisLabelIntersectAction.wrap,
              majorGridLines: MajorGridLines(
                width: 1,
                color: AppColors.borderColor,
                dashArray: <double>[5, 5],
              ),
              majorTickLines: const MajorTickLines(size: 0),
              opposedPosition: false,
              labelFormat:
                  '${graphDataList[0].valuePrefix[0]}{value}${graphDataList[0].valueSuffix[0]}',
              //desiredIntervals: 4,
            ),
            series: <CartesianSeries>[
              for (
                int seriesIndex = 0;
                seriesIndex < graphDataList[0].seriesData.length;
                seriesIndex++
              )
                if (graphDataList[0].seriesType[seriesIndex] == 'column')
                  ColumnSeries<CvsModel, String>(
                    enableTooltip: columnVsSplineData.tooltipEnable,

                    //dataLabelSettings: DataLabelSettings(isVisible: true),
                    name: graphDataList[0].name[seriesIndex],
                    dataSource: graphDataList,
                    xValueMapper:
                        (CvsModel data, _) =>
                            setXValue(value: data.xAxis), //data.xAxis,
                    yValueMapper:
                        (CvsModel data, _) => data.seriesData[seriesIndex],
                    color:
                        (graphDataList[0].color[seriesIndex %
                            graphDataList[0].color.length]),
                    onPointTap: (pointInteractionDetails) {
                      // if (onColumnTap != null) {
                      //   onColumnTap(pointInteractionDetails.pointIndex ?? 0);
                      // }
                    },
                    borderWidth: 1,
                    borderColor: AppColors.textColor,
                    selectionBehavior: SelectionBehavior(enable: true),
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  )
                else if (graphDataList[0].seriesType[seriesIndex] == 'spline')
                  SplineSeries<CvsModel, String>(
                    selectionBehavior: SelectionBehavior(enable: true),
                    enableTooltip: columnVsSplineData.tooltipEnable,

                    markerSettings: MarkerSettings(
                      isVisible: true,
                      height: 10,
                      width: 10,
                      color:
                          graphDataList[0].color[seriesIndex %
                              graphDataList[0].color.length],
                      shape: DataMarkerType.circle,
                      borderWidth: 3,
                      borderColor: Colors.white,
                    ),
                    name: graphDataList[0].name[seriesIndex],
                    dataSource: graphDataList,
                    xValueMapper:
                        (CvsModel data, _) =>
                            setXValue(value: data.xAxis), // data.xAxis,
                    yValueMapper:
                        (CvsModel data, _) => data.seriesData[seriesIndex],
                    yAxisName: 'yAxis',
                    color:
                        (graphDataList[0].color[seriesIndex %
                            graphDataList[0].color.length]),
                  )
                else if (graphDataList[0].seriesType[seriesIndex] == 'line')
                  LineSeries<CvsModel, String>(
                    enableTooltip: columnVsSplineData.tooltipEnable,
                    selectionBehavior: SelectionBehavior(enable: true),
                    markerSettings: MarkerSettings(
                      isVisible: true,
                      height: 10,
                      width: 10,
                      color:
                          graphDataList[0].color[seriesIndex %
                              graphDataList[0].color.length],
                      shape: DataMarkerType.circle,
                    ),
                    name: graphDataList[0].name[seriesIndex],
                    dataSource: graphDataList,
                    xValueMapper:
                        (CvsModel data, _) =>
                            setXValue(value: data.xAxis), // data.xAxis,
                    yValueMapper:
                        (CvsModel data, _) => data.seriesData[seriesIndex],
                    yAxisName: 'yAxis',
                    color:
                        (graphDataList[0].color[seriesIndex %
                            graphDataList[0].color.length]),
                  ),
            ],
            axes: <ChartAxis>[
              NumericAxis(
                name: 'yAxis',
                title: AxisTitle(text: graphDataList[0].yTitle[1]),
                numberFormat: NumberFormat.compact(locale: 'en_US'),
                // autoScrollingMode: AutoScrollingMode.end,
                axisLine: const AxisLine(width: 0),
                minimum: minYValueSpline,
                labelIntersectAction: AxisLabelIntersectAction.trim,
                majorGridLines: const MajorGridLines(width: 0),
                majorTickLines: const MajorTickLines(size: 0),
                opposedPosition: true,
                labelFormat:
                    '${graphDataList[0].valuePrefix[1]}{value}${graphDataList[0].valueSuffix[1]}',
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

class TooltipWidget extends StatelessWidget {
  const TooltipWidget({
    super.key,
    required this.seriesName,
    required this.xValue,
    this.xValue2 = '',
    required this.valuePrefix,
    required this.yValue,
    this.yValue2 = '',
    required this.valueSuffix,
    this.visibleLastField = false,
  });

  final String seriesName;
  final String xValue;
  final String xValue2;
  final String valuePrefix;
  final String yValue;
  final String yValue2;
  final String valueSuffix;
  final bool visibleLastField;

  @override
  Widget build(BuildContext context) {
    print("Visible last field: $visibleLastField");

    getDecimalValue() {
      // Extract the numeric part
      String numericPart = yValue.replaceAll(RegExp(r'[A-Za-z]'), '');
      double value = double.parse(numericPart);
      String formattedNumeric = '';

      // Extract the unit part
      String unitPart = yValue.replaceAll(RegExp(r'[0-9.]'), '');
      // Format the numeric part
      if (valuePrefix == "\$") {
        formattedNumeric = value.toStringAsFixed(1);
        //formattedNumeric = value.truncateToDecimalPlaces(2).toString();
      } else if (valueSuffix == "%") {
        // formattedNumeric = value.truncateToDecimalPlaces(2).toString();
        formattedNumeric = value.toStringAsFixed(2);
      } else {
        formattedNumeric = value.truncateToDecimalPlaces(0).toString();
        // formattedNumeric = value.toStringAsFixed(0);
      }

      // Combine the formatted numeric part and the unit part
      String formattedString = formattedNumeric + unitPart;
      return formattedString;

      // if (valuePrefix == "\$") {
      //   valueWithPrecision = value.toStringAsFixed(1);
      // } else if (valueSuffix == "%") {
      //   valueWithPrecision = value.toStringAsFixed(2);
      // } else {
      //   valueWithPrecision = value.toStringAsFixed(2);
      // }
      // print(" ${valueWithPrecision}");
      // return valueWithPrecision.trim();
    }

    return Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.all(Radius.circular(5)),
      ),
      // height: visibleLastField ? 80 : 60,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Visibility(
            visible: seriesName.isNotEmpty,
            child: Text(
              seriesName.trim(),
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: 5),
          Text(
            xValue.trim(),
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 2,
          ),
          Text(
            '$valuePrefix$yValue$valueSuffix',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w700,
            ),
            maxLines: 2,
          ),
          Visibility(
            visible: visibleLastField,
            child: Text(
              '${xValue2.trim()}: $yValue2',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String setXValue({required String value}) {
  List<String> valueList = value.split(" ");
  List<String> newValueList = [];
  for (int i = 0; i < valueList.length; i++) {
    if (valueList[i].length > 10) {
      String temp =
          "${valueList[i].substring(0, 10)}-\n${valueList[i].substring(10, valueList[i].length)}";
      newValueList.add("$temp\n");
    } else {
      newValueList.add("${valueList[i]}\n");
    }
  }
  return newValueList.join();
}

extension TruncateDoubles on double {
  double truncateToDecimalPlaces(int fractionalDigits) =>
      (this * pow(10, fractionalDigits)).truncate() / pow(10, fractionalDigits);
}

Widget buildPieChart({required PieModel pieChartData}) {
  // if (totalForPie == 0) {
  //   return graphNoDataToDisplayWidget();
  // }
  return Container(
    height: 400,
    child: SfTheme(
      data: SfThemeData(
        // brightness: isDark ? Brightness.dark : Brightness.light,
        brightness: Brightness.light,
      ),
      child: SfCircularChart(
        series: <CircularSeries>[
          // Renders doughnut chart
          DoughnutSeries(
            dataSource: pieChartData.pieChartData,
            pointColorMapper:
                (datum, index) =>
                //commented because color of unclassified legend not coming right
                // datum.y.toString().contains("-")
                //     ? Colors.transparent
                //     :
                AppColors().hexToColor(datum.color),
            xValueMapper: (datum, index) => datum.x.toString().trim(),
            yValueMapper: (datum, index) => datum.y > 0 ? datum.y : 0,
            innerRadius: "80%",
            enableTooltip: true,
          ),
        ],
        tooltipBehavior: TooltipBehavior(
          builder: (data, point, series, pointIndex, seriesIndex) {
            double total = 0;
            for (var dataMain in pieChartData.pieChartData) {
              if (dataMain.y > 0) {
                total = total + dataMain.y;
              }
            }
            return Visibility(
              visible: (point.y ?? 0) > 0,
              child: TooltipWidget(
                seriesName: point.x.toString(),
                // xValue: point.x.toString(),
                xValue:
                    NumberFormat.compactCurrency(
                      decimalDigits: int.parse(
                        pieChartData.pieChartData[seriesIndex].value!
                            .toString(),
                      ),
                    ).toString(),
                valuePrefix: "",
                yValue:
                    NumberFormat.compactCurrency(
                      decimalDigits: 10000,
                    ).toString(),
                // NumberFormat.compactCurrency(
                //   decimalDigits:
                //       (pieChartData.pieChartData[seriesIndex].y * 100) /
                //       total,
                // ).toString(),
                valueSuffix: "%",
              ),
            );
          },
          enable: true,
          //format: 'point.x\n point.y %'
        ),
        legend: Legend(
          isVisible: true,
          position: LegendPosition.bottom,
          overflowMode: LegendItemOverflowMode.wrap,
        ),
        annotations: [
          CircularChartAnnotation(
            widget: Text(
              '1000',
              // "\$ ${commaSeparatedValue(value: totalForPie.toString())}",
              style: TextStyle(fontSize: 20, color: AppColors.textColor),
            ),
          ),
        ],
      ),
    ),
  );
}
