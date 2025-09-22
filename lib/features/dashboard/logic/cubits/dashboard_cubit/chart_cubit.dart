import 'dart:math';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/features/dashboard/data/models/chart_data_points.dart';
import 'package:mis/features/dashboard/data/models/last12_month_model.dart';
import 'package:mis/features/dashboard/data/repositories/dashboard_repository.dart/dashboard_repository.dart';
import 'package:mis/features/dashboard/presentation/widgets/graph_widget.dart';
import 'chart_state.dart';

class ChartCubit extends Cubit<ChartState> {
  ChartCubit() : super(ChartInitial());

  List<Last12MonthDataModel> responseData = [];

  Future<void> fetchChartData(String title) async {
    emit(ChartLoading());
    try {
      // In a real app, you would call a repository here to get data from an API.
      Last12MonthModel response = await DashboardRepository()
          .getLast12MonthData(title);
      responseData = response.data;

      List<CvsModel> dynamicGraphLists = [];

      List<dynamic> xCategories = [];
      List<double> yAmount = [];
      List<double> yPer = [];
      for (int i = 0; i < responseData.length; i++) {
        if (responseData[i].particular == title) {
          for (int j = 0; j < responseData[i].data.length; j++) {
            xCategories.add(responseData[i].data[j].date);
            yAmount.add(responseData[i].data[j].value);
            yPer.add(responseData[i].data[j].percentage);
          }
        }
      }

      // var seriesList = response[i].series;
      for (int j = 0; j < xCategories.length; j++) {
        List<double> dataPoints = [];
        List<String> seriesType = [];
        List<String> nameString = [];
        List<Color> colorString = [];
        List<String> yTitle = [];
        List<String> prefixString = [];
        List<String> suffixString = [];

        double dataPoint = 0;
        if (yAmount.length > j) {
          dataPoint = double.parse(yAmount[j].toString());
        }

        dataPoints.add(dataPoint);
        seriesType.add('column');
        nameString.add('Amount');
        yTitle.add('Amount');
        prefixString.add('\$');
        suffixString.add('');
        colorString.add(AppColors.primaryColor);
        // colorString.add(AppColors().hexToColor('#47B645'));

        dataPoint = 0;
        if (yAmount.length > j) {
          dataPoint = yPer[j];
        }

        dataPoints.add(dataPoint);
        seriesType.add('spline');
        nameString.add('Percentage');
        yTitle.add('Percentage');
        prefixString.add('');
        suffixString.add('%');
        colorString.add(AppColors.primaryColor.withGreen(155));
        // colorString.add(AppColors().hexToColor('#47B645'));

        dynamicGraphLists.add(
          CvsModel(
            xAxis: xCategories[j],
            seriesData: dataPoints,
            seriesType: seriesType,
            yTitle: yTitle,
            name: nameString,
            color: colorString,
            valuePrefix: prefixString,
            valueSuffix: suffixString,
          ),
        );
      }

      emit(
        ChartLoaded(
          dataPoints: ColumnVsSplineGraphModel(
            dynamicGraphLists: dynamicGraphLists,
            xTitle: 'Month',
            tooltipEnable: true,
          ),
        ),
      );
    } catch (e) {
      emit(ChartError('Failed to fetch data: $e'));
    }
  }

  // void fetchPieChartData(int index) {
  //   print('index1111: $index');
  //   if (state is ChartLoaded) {
  //     final current = state as ChartLoaded;
  //     // response.data[index].r;
  //     // pieModel = current.pieModel;
  //     pieModel.pieChartData.clear();
  //     List<double> amount = [];
  //     List<String> x = [
  //       'Technomark',
  //       'Gyaata',
  //       'Pathquest',
  //       'Gex India',
  //       'Pathquest US',
  //       'Gex US',
  //     ];
  //     amount.add(
  //       double.parse(responseData[index].netProfitTechnomark.toString()),
  //     );
  //     amount.add(double.parse(responseData[index].netProfitGyaata.toString()));
  //     amount.add(
  //       double.parse(responseData[index].netProfitPathquest.toString()),
  //     );
  //     amount.add(
  //       double.parse(responseData[index].netProfitGexIndia.toString()),
  //     );
  //     amount.add(
  //       double.parse(responseData[index].netProfitPathquestUS.toString()),
  //     );
  //     amount.add(double.parse(responseData[index].netProfitGexUS.toString()));
  //     List<String> color = [
  //       '#47B645',
  //       '#FFC107',
  //       '#FF9800',
  //       '#F44336',
  //       '#E91E63',
  //     ];
  //     for (int i = 0; i < 5; i++) {
  //       pieModel.pieChartData.add(
  //         PieChartDataModel(x: x[i], y: amount[i], color: color[i]),
  //       );
  //     }
  //     emit(current.copyWith(pieModel: pieModel));
  //   }
  // }
}
