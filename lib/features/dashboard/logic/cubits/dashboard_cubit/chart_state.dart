import 'package:mis/features/dashboard/data/models/chart_data_points.dart';
import 'package:mis/features/dashboard/presentation/widgets/graph_widget.dart';

abstract class ChartState {}

class ChartInitial extends ChartState {}

class ChartLoading extends ChartState {}

class ChartLoaded extends ChartState {
  final ColumnVsSplineGraphModel dataPoints;
  final PieModel? pieModel;
  ChartLoaded({required this.dataPoints, this.pieModel});

  ChartLoaded copyWith({
    ColumnVsSplineGraphModel? dataPoints,
    PieModel? pieModel,
  }) {
    return ChartLoaded(
      dataPoints: dataPoints ?? this.dataPoints,
      pieModel: pieModel ?? this.pieModel,
    );
  }
}

class ChartError extends ChartState {
  final String message;
  ChartError(this.message);
}
