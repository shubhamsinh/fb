// --- New Dashboard State File (dashboard_state.dart) ---
import 'package:mis/features/dashboard/presentation/screens/dashboard_screen.dart';

abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<RevenueItem> revenueItems;
  final int selectedFilterName;
  final DateTime selectedDate;
  final DateTime startDate;
  final DateTime endDate;
  final String selectedMonth1;
  final String selectedMonth2;
  final String column1Name;
  final String column2Name;

  DashboardLoaded({
    required this.revenueItems,
    required this.selectedFilterName,
    required this.selectedDate,
    required this.startDate,
    required this.endDate,
    required this.selectedMonth1,
    required this.selectedMonth2,
    required this.column1Name,
    required this.column2Name,
  });
}

class DashboardError extends DashboardState {
  final String message;

  DashboardError({required this.message});
}

class DashboardFiltered extends DashboardLoaded {
  DashboardFiltered({
    required super.revenueItems,
    required super.selectedFilterName,
    required super.selectedDate,
    required super.startDate,
    required super.endDate,
    required super.selectedMonth1,
    required super.selectedMonth2,
    required super.column1Name,
    required super.column2Name,
  });
}
