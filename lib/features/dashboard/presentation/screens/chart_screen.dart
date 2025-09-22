import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mis/features/dashboard/data/models/chart_data_points.dart';
import 'package:mis/features/dashboard/logic/cubits/dashboard_cubit/chart_cubit.dart';
import 'package:mis/features/dashboard/logic/cubits/dashboard_cubit/chart_state.dart';
import 'package:mis/features/dashboard/presentation/widgets/graph_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartScreen extends StatelessWidget {
  final String title;

  const ChartScreen({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChartCubit()..fetchChartData(title),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(title, style: const TextStyle(color: Colors.black)),
          foregroundColor: Colors.black,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: Center(
          child: BlocBuilder<ChartCubit, ChartState>(
            builder: (context, state) {
              if (state is ChartLoading) {
                return const CircularProgressIndicator();
              } else if (state is ChartLoaded) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      BlocSelector<
                        ChartCubit,
                        ChartState,
                        ColumnVsSplineGraphModel?
                      >(
                        selector: (state) {
                          if (state is ChartLoaded) {
                            return state.dataPoints;
                          }
                          return null;
                        },
                        builder: (context, dataPoints) {
                          if (dataPoints == null) {
                            return graphNoDataToDisplayWidget();
                          }
                          return columnVsSplineWidget(
                            columnVsSplineData: dataPoints,
                            onColumnTap: (int index) {
                              // context.read<ChartCubit>().fetchPieChartData(
                              //   index,
                              // );
                              // print(index);
                            },
                          );
                        },
                      ),
                      // const SizedBox(height: 10),
                      // BlocSelector<ChartCubit, ChartState, PieModel?>(
                      //   selector: (state) {
                      //     if (state is ChartLoaded) {
                      //       return state.pieModel;
                      //     }
                      //     return null;
                      //   },
                      //   builder: (context, PieModel) {
                      //     if (PieModel == null) {
                      //       return graphNoDataToDisplayWidget();
                      //     }
                      //     return buildPieChart(pieChartData: PieModel);
                      //   },
                      // ),
                    ],
                  ),
                );
              } else if (state is ChartError) {
                return Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
