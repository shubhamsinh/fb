import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/features/dashboard/data/models/date_range_model.dart';
import 'package:mis/features/dashboard/data/models/last12_month_model.dart';
import 'package:mis/features/dashboard/data/models/month_compare_model.dart';
import 'package:mis/features/dashboard/data/models/single_date_model.dart';
import 'package:mis/features/dashboard/data/repositories/dashboard_repository.dart/dashboard_repository.dart';
import 'package:mis/features/dashboard/logic/cubits/dashboard_cubit/dashboard_state.dart';
import 'package:mis/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:mis/features/dashboard/presentation/widgets/month_picker.dart';

class DashboardCubit extends Cubit<DashboardState> {
  DashboardCubit() : super(DashboardInitial()) {
    _maxDate = DateTime.now().subtract(const Duration(days: 1));
    _selectedDate = _maxDate;
    _endDate = _maxDate;
    _startDate = DateTime.now().subtract(const Duration(days: 30));
    _selectedDateRange = DateTimeRange(start: _startDate, end: _endDate);
    _selectedMonth1 = DateFormat('yyyy-MM').format(_startDate);
    _selectedMonth2 = DateFormat('yyyy-MM').format(_endDate);

    fetchDashboardData();
  }

  final DashboardRepository dashboardRepository = DashboardRepository();

  final NumberFormat _numberFormat = NumberFormat.decimalPattern('hi');
  final Random _random = Random();

  late DateTime _selectedDate;
  late DateTime _maxDate;

  late DateTimeRange _selectedDateRange;
  late DateTime _startDate;
  late DateTime _endDate;

  late String _selectedMonth1;
  late String _selectedMonth2;

  final Map<int, String> filters = {
    0: 'Select a Day',
    1: 'Select Date Range',
    2: 'Compare by Months',
  };

  List<String> notParticular = [
    'Conversion Rate',
    'India Direct Staff',
    'India Indirect Staff',
    'netProfitGroupCompanies',
  ];

  int selectedFilterIndex = 0;

  Future fetchDashboardData() async {
    emit(DashboardLoading());
    // try {
    // final response = await dashboardRepository.getDailyData(
    //   _selectedDate.toIso8601String(),
    // );

    Last12MonthModel response = await dashboardRepository.getDailyData(
      _selectedDate.toIso8601String(),
    );

    if (response.success == false) {
      emit(DashboardError(message: 'Something went wrong'));
    } else {
      final revenueItems = _parseRevenueData(response);
      emit(
        DashboardLoaded(
          revenueItems: revenueItems,
          selectedFilterName: selectedFilterIndex,
          selectedDate: _selectedDate,
          startDate: _startDate,
          endDate: _endDate,
          selectedMonth1: _selectedMonth1,
          selectedMonth2: _selectedMonth2,
          column1Name:
              DateFormat("yyyy-MM-dd")
                  .format(DateTime.parse(response.data[0].data[0].date))
                  .toString(), // response.data.selectedDay.date,
          column2Name: response.data[0].data[1].date,
          // DateFormat("MMM yy")
          //     .format(DateTime.parse(response.data[0].data[1].date))
          //     .toString(),
        ),
      );
    }
    // } catch (e) {
    //   emit(DashboardError(message: 'Failed to fetch data: $e'));
    // }
  }

  Future fetchDashboardDataByDateRange() async {
    emit(DashboardLoading());
    // try {

    Last12MonthModel response = await dashboardRepository.getDateRangeData(
      _startDate.toIso8601String(),
      _endDate.toIso8601String(),
    );

    if (response.success == false) {
      emit(DashboardError(message: 'Something went wrong'));
    } else {
      final revenueItems = _parseRevenueDataForDateRange(response);
      emit(
        DashboardLoaded(
          revenueItems: revenueItems,
          selectedFilterName: selectedFilterIndex,
          selectedDate: _selectedDate,
          startDate: _startDate,
          endDate: _endDate,
          selectedMonth1: _selectedMonth1,
          selectedMonth2: _selectedMonth2,
          column1Name: 'Value',
          column2Name: '',
        ),
      );
    }
    // } catch (e) {
    //   emit(DashboardError(message: 'Failed to fetch data: $e'));
    // }
  }

  Future fetchDashboardDataByMonth() async {
    emit(DashboardLoading());
    // try {

    Last12MonthModel response = await dashboardRepository
        .getMonthComparisonData(_selectedMonth1, _selectedMonth2);

    if (response.success == false) {
      emit(DashboardError(message: 'Something went wrong'));
    } else {
      final revenueItems = _parseRevenueData(response);
      emit(
        DashboardLoaded(
          revenueItems: revenueItems,
          selectedFilterName: selectedFilterIndex,
          selectedDate: _selectedDate,
          startDate: _startDate,
          endDate: _endDate,
          selectedMonth1: _selectedMonth1,
          selectedMonth2: _selectedMonth2,
          column1Name: response.data[0].data[0].date,
          column2Name: response.data[0].data[1].date,
        ),
      );
    }
    // } catch (e) {
    //   emit(DashboardError(message: 'Failed to fetch data: $e'));
    // }
  }

  void fetchPreviousDayData() {
    _selectedDate = _selectedDate.subtract(const Duration(days: 1));
    fetchDashboardData();
  }

  void fetchNextDayData() {
    if (_selectedDate.isBefore(_maxDate)) {
      _selectedDate = _selectedDate.add(const Duration(days: 1));
      fetchDashboardData();
    }
  }

  void updateFilterSelection(int index) {
    if (index == selectedFilterIndex) {
      return;
    }

    selectedFilterIndex = index;
    // Re-fetch data or update UI based on the new filter
    if (index == 0) {
      fetchDashboardData();
    } else if (index == 1) {
      fetchDashboardDataByDateRange();
    } else if (index == 2) {
      // Compare by Months
      fetchDashboardDataByMonth();
    }
  }

  // void applyFilter(BuildContext context) {
  //   if (selectedFilter == 0) {
  //     selectDate(context);
  //   } else if (selectedFilter == 1) {
  //     selectDateRange(context);
  //   } else if (selectedFilter == 2) {
  //     fetchDashboardData(); // Or custom logic for "Compare by Months"
  //   }
  // }

  DateTime? selectedStart;
  DateTime? selectedEnd;

  void openMonthPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: MonthPicker(
            initiallySelected: [
              if (selectedStart != null) selectedStart!,
              if (selectedEnd != null) selectedEnd!,
            ],
            onRangeSelected: (start, end) {
              print("Start: $start, End: $end");
              selectedStart = start;
              selectedEnd = end;
              _selectedMonth1 = DateFormat('yyyy-MM').format(start);
              _selectedMonth2 = DateFormat('yyyy-MM').format(end);
              fetchDashboardDataByMonth();
              Navigator.pop(context);
            },
          ),
        );
      },
    );
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2010),
      lastDate: _maxDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.secondaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      _selectedDate = pickedDate;
      fetchDashboardData();
    }
  }

  Future<void> selectDateRange(BuildContext context) async {
    final DateTimeRange? pickedDate = await showDateRangePicker(
      context: context,
      initialDateRange: DateTimeRange(start: _startDate, end: _endDate),
      firstDate: DateTime(2010),
      lastDate: _maxDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.secondaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != _selectedDateRange) {
      _selectedDateRange = pickedDate;
      _startDate = pickedDate.start;
      _endDate = pickedDate.end;
      fetchDashboardDataByDateRange();
    }
  }

  String _getMockPercentage({bool wantNegative = true}) {
    var randomNum = _random.nextDouble() * 100;
    if (randomNum < 10 && wantNegative) {
      return '-${randomNum.toStringAsFixed(2)}%';
    } else {
      return '${(_random.nextDouble() * 100).toStringAsFixed(2)}%';
    }
  }

  String formatCurrency(num? amount) {
    if (amount == null) {
      return "0";
    }
    if (amount >= 1000000000) {
      // Billions
      double value = amount / 1000000000;
      return "\$${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2)}B";
    } else if (amount >= 1000000) {
      // Millions
      double value = amount / 1000000;
      return "\$${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2)}M";
    } else if (amount >= 1000) {
      // Thousands
      double value = amount / 1000;
      return "\$${value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2)}K";
    } else {
      // Just return as is
      return "\$$amount";
    }
  }

  List<RevenueItem> _parseRevenueData(Last12MonthModel responseData) {
    List<RevenueItem> revenueItems = [];

    for (int i = 0; i < responseData.data.length; i++) {
      RevenueItem item = RevenueItem(
        heads: responseData.data[i].particular,
        inr: "\$${responseData.data[i].data[0].value.toStringAsFixed(1)}M",
        usd: "\$${responseData.data[i].data[1].value.toStringAsFixed(1)}M",
        isBold: responseData.data[i].isBold,
        inrPercentage: "${responseData.data[i].data[0].percentage}%",
        usdPercentage: "${responseData.data[i].data[1].percentage}%",
        target: "${responseData.data[i].target}%",
      );
      revenueItems.add(item);
    }

    return revenueItems;

    // final inrData = responseData.data.selectedDay;
    // final usdData = responseData.data.prevMonthDay;

    // Existing fields
    // final String revenueInr = formatCurrency(inrData.revenue);
    // final String salaryDirectInr = formatCurrency(inrData.salaryDirect);
    // final String salaryIndirectInr = formatCurrency(inrData.salaryIndirect);
    // final String occupancyInr = formatCurrency(inrData.occupancy);
    // final String itInr = formatCurrency(inrData.it);
    // final String gAndAInr = formatCurrency(inrData.ga);
    // final String usExpensesInr = formatCurrency(inrData.usExpenses);
    // final String ukAudCostInr = formatCurrency(inrData.ukAudCost);
    // final String ebidtaInr = formatCurrency(inrData.ebidta);
    // final String financeCostDepreciationInr = formatCurrency(
    //   inrData.financeCostDepreciation,
    // );
    // final String netProfitBeforeTaxInr = formatCurrency(
    //   inrData.netProfitBeforeTax,
    // );
    // final String netProfitTechnomarkInr = formatCurrency(
    //   inrData.netProfitTechnomark,
    // );
    // final String netProfitGyaataInr = formatCurrency(inrData.netProfitGyaata);
    // final String netProfitPathquestInr = formatCurrency(
    //   inrData.netProfitPathquest,
    // );
    // final String netProfitGexIndiaInr = formatCurrency(
    //   inrData.netProfitGexIndia,
    // );
    // final String netProfitPathquestUSInr = formatCurrency(
    //   inrData.netProfitPathquestUS,
    // );
    // final String netProfitGexUSInr = formatCurrency(inrData.netProfitGexUS);

    // final String revenueUsd = formatCurrency(usdData.revenue);
    // final String salaryDirectUsd = formatCurrency(usdData.salaryDirect);
    // final String salaryIndirectUsd = formatCurrency(usdData.salaryIndirect);
    // final String occupancyUsd = formatCurrency(usdData.occupancy);
    // final String itUsd = formatCurrency(usdData.it);
    // final String gAndAUsd = formatCurrency(usdData.ga);
    // final String usExpensesUsd = formatCurrency(usdData.usExpenses);
    // final String ukAudCostUsd = formatCurrency(usdData.ukAudCost);
    // final String ebidtaUsd = formatCurrency(usdData.ebidta);
    // final String financeCostDepreciationUsd = formatCurrency(
    //   usdData.financeCostDepreciation,
    // );
    // final String netProfitBeforeTaxUsd = formatCurrency(
    //   usdData.netProfitBeforeTax,
    // );
    // final String netProfitTechnomarkUsd = formatCurrency(
    //   usdData.netProfitTechnomark,
    // );
    // final String netProfitGyaataUsd = formatCurrency(usdData.netProfitGyaata);
    // final String netProfitPathquestUsd = formatCurrency(
    //   usdData.netProfitPathquest,
    // );
    // final String netProfitGexIndiaUsd = formatCurrency(
    //   usdData.netProfitGexIndia,
    // );
    // final String netProfitPathquestUSUsd = formatCurrency(
    //   usdData.netProfitPathquestUS,
    // );
    // final String netProfitGexUSUsd = formatCurrency(usdData.netProfitGexUS);

    // // Mock target values for the new column
    // final String revenueTarget = "80.00%";

    // return [
    //   RevenueItem(
    //     'Revenue',
    //     revenueInr,
    //     revenueUsd,
    //     isBold: true,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: '100.00%',
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'India Direct',
    //     salaryDirectInr,
    //     salaryDirectUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'India Indirect',
    //     salaryIndirectInr,
    //     salaryIndirectUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Occupancy',
    //     occupancyInr,
    //     occupancyUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'IT',
    //     itInr,
    //     itUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'G&A',
    //     gAndAInr,
    //     gAndAUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'US Cost',
    //     usExpensesInr,
    //     usExpensesUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'UK/AUD Cost',
    //     ukAudCostInr,
    //     ukAudCostUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'EBITDA',
    //     ebidtaInr,
    //     ebidtaUsd,
    //     isBold: true,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Finance C&D',
    //     financeCostDepreciationInr,
    //     financeCostDepreciationUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Net PBT',
    //     netProfitBeforeTaxInr,
    //     netProfitBeforeTaxUsd,
    //     isBold: true,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Technomark',
    //     netProfitTechnomarkInr,
    //     netProfitTechnomarkUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gyaata',
    //     netProfitGyaataInr,
    //     netProfitGyaataUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Pathquest',
    //     netProfitPathquestInr,
    //     netProfitPathquestUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gex India',
    //     netProfitGexIndiaInr,
    //     netProfitGexIndiaUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Pathquest US',
    //     netProfitPathquestUSInr,
    //     netProfitPathquestUSUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gex US',
    //     netProfitGexUSInr,
    //     netProfitGexUSUsd,
    //     target: _getMockPercentage(wantNegative: false),
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    // ];
  }

  List<RevenueItem> _parseRevenueDataForMonthCompare(
    Last12MonthModel responseData,
  ) {
    List<RevenueItem> revenueItems = [];

    for (int i = 0; i < responseData.data.length; i++) {
      RevenueItem item = RevenueItem(
        heads: responseData.data[i].particular,
        inr: formatCurrency(responseData.data[i].data[0].value),
        usd: formatCurrency(responseData.data[i].data[1].value),
        inrPercentage: responseData.data[i].data[0].percentage.toString(),
        usdPercentage: responseData.data[i].data[1].percentage.toString(),
        target: formatCurrency(responseData.data[i].target),
      );
      revenueItems.add(item);
    }

    return revenueItems;

    // final inrData = responseData.data.month1;
    // final usdData = responseData.data.month2;

    // // Existing fields
    // final String revenueInr = formatCurrency(inrData.revenue);
    // final String salaryDirectInr = formatCurrency(inrData.salaryDirect);
    // final String salaryIndirectInr = formatCurrency(inrData.salaryIndirect);
    // final String occupancyInr = formatCurrency(inrData.occupancy);
    // final String itInr = formatCurrency(inrData.it);
    // final String gAndAInr = formatCurrency(inrData.ga);
    // final String usExpensesInr = formatCurrency(inrData.usExpenses);
    // final String ukAudCostInr = formatCurrency(inrData.ukAudCost);
    // final String ebidtaInr = formatCurrency(inrData.ebidta);
    // final String financeCostDepreciationInr = formatCurrency(
    //   inrData.financeCostDepreciation,
    // );
    // final String netProfitBeforeTaxInr = formatCurrency(
    //   inrData.netProfitBeforeTax,
    // );
    // final String netProfitTechnomarkInr = formatCurrency(
    //   inrData.netProfitTechnomark,
    // );
    // final String netProfitGyaataInr = formatCurrency(inrData.netProfitGyaata);
    // final String netProfitPathquestInr = formatCurrency(
    //   inrData.netProfitPathquest,
    // );
    // final String netProfitGexIndiaInr = formatCurrency(
    //   inrData.netProfitGexIndia,
    // );
    // final String netProfitPathquestUSInr = formatCurrency(
    //   inrData.netProfitPathquestUS,
    // );
    // final String netProfitGexUSInr = formatCurrency(inrData.netProfitGexUS);

    // final String revenueUsd = formatCurrency(usdData.revenue);
    // final String salaryDirectUsd = formatCurrency(usdData.salaryDirect);
    // final String salaryIndirectUsd = formatCurrency(usdData.salaryIndirect);
    // final String occupancyUsd = formatCurrency(usdData.occupancy);
    // final String itUsd = formatCurrency(usdData.it);
    // final String gAndAUsd = formatCurrency(usdData.ga);
    // final String usExpensesUsd = formatCurrency(usdData.usExpenses);
    // final String ukAudCostUsd = formatCurrency(usdData.ukAudCost);
    // final String ebidtaUsd = formatCurrency(usdData.ebidta);
    // final String financeCostDepreciationUsd = formatCurrency(
    //   usdData.financeCostDepreciation,
    // );
    // final String netProfitBeforeTaxUsd = formatCurrency(
    //   usdData.netProfitBeforeTax,
    // );
    // final String netProfitTechnomarkUsd = formatCurrency(
    //   usdData.netProfitTechnomark,
    // );
    // final String netProfitGyaataUsd = formatCurrency(usdData.netProfitGyaata);
    // final String netProfitPathquestUsd = formatCurrency(
    //   usdData.netProfitPathquest,
    // );
    // final String netProfitGexIndiaUsd = formatCurrency(
    //   usdData.netProfitGexIndia,
    // );
    // final String netProfitPathquestUSUsd = formatCurrency(
    //   usdData.netProfitPathquestUS,
    // );
    // final String netProfitGexUSUsd = formatCurrency(usdData.netProfitGexUS);

    // // Mock target values for the new column
    // final String revenueTarget = "80.00%";

    // return [
    //   RevenueItem(
    //     'Revenue',
    //     revenueInr,
    //     revenueUsd,
    //     isBold: true,
    //     target: revenueTarget,
    //     inrPercentage: '100.00%',
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'India Direct',
    //     salaryDirectInr,
    //     salaryDirectUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'India Indirect',
    //     salaryIndirectInr,
    //     salaryIndirectUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Occupancy',
    //     occupancyInr,
    //     occupancyUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'IT',
    //     itInr,
    //     itUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'G&A',
    //     gAndAInr,
    //     gAndAUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'US Cost',
    //     usExpensesInr,
    //     usExpensesUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'UK/AUD Cost',
    //     ukAudCostInr,
    //     ukAudCostUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'EBITDA',
    //     ebidtaInr,
    //     ebidtaUsd,
    //     isBold: true,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Finance C&D',
    //     financeCostDepreciationInr,
    //     financeCostDepreciationUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Net PBT',
    //     netProfitBeforeTaxInr,
    //     netProfitBeforeTaxUsd,
    //     isBold: true,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Technomark',
    //     netProfitTechnomarkInr,
    //     netProfitTechnomarkUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gyaata',
    //     netProfitGyaataInr,
    //     netProfitGyaataUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Pathquest',
    //     netProfitPathquestInr,
    //     netProfitPathquestUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gex India',
    //     netProfitGexIndiaInr,
    //     netProfitGexIndiaUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Pathquest US',
    //     netProfitPathquestUSInr,
    //     netProfitPathquestUSUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gex US',
    //     netProfitGexUSInr,
    //     netProfitGexUSUsd,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    // ];
  }

  List<RevenueItem> _parseRevenueDataForDateRange(
    Last12MonthModel responseData,
  ) {
    List<RevenueItem> revenueItems = [];

    for (int i = 0; i < responseData.data.length; i++) {
      RevenueItem item = RevenueItem(
        heads: responseData.data[i].particular,
        inr: "\$${responseData.data[i].data[0].value.toStringAsFixed(1)}M",
        usd: formatCurrency(0),
        isBold: responseData.data[i].isBold,
        inrPercentage: "\$${responseData.data[i].data[0].percentage}%",
        usdPercentage: 0.toString(),
        target: "\$${responseData.data[i].target}%",
      );
      revenueItems.add(item);
    }

    return revenueItems;

    // final inrData = responseData.data;

    // // Existing fields
    // final String revenueInr = formatCurrency(inrData.revenue);
    // final String salaryDirectInr = formatCurrency(inrData.salaryDirect);
    // final String salaryIndirectInr = formatCurrency(inrData.salaryIndirect);
    // final String occupancyInr = formatCurrency(inrData.occupancy);
    // final String itInr = formatCurrency(inrData.it);
    // final String gAndAInr = formatCurrency(inrData.ga);
    // final String usExpensesInr = formatCurrency(inrData.usExpenses);
    // final String ukAudCostInr = formatCurrency(inrData.ukAudCost);
    // final String ebidtaInr = formatCurrency(inrData.ebidta);
    // final String financeCostDepreciationInr = formatCurrency(
    //   inrData.financeCostDepreciation,
    // );
    // final String netProfitBeforeTaxInr = formatCurrency(
    //   inrData.netProfitBeforeTax,
    // );
    // final String netProfitTechnomarkInr = formatCurrency(
    //   inrData.netProfitTechnomark,
    // );
    // final String netProfitGyaataInr = formatCurrency(inrData.netProfitGyaata);
    // final String netProfitPathquestInr = formatCurrency(
    //   inrData.netProfitPathquest,
    // );
    // final String netProfitGexIndiaInr = formatCurrency(
    //   inrData.netProfitGexIndia,
    // );
    // final String netProfitPathquestUSInr = formatCurrency(
    //   inrData.netProfitPathquestUS,
    // );
    // final String netProfitGexUSInr = formatCurrency(inrData.netProfitGexUS);

    // // Mock target values for the new column
    // final String revenueTarget = "80.00%";

    // return [
    //   RevenueItem(
    //     'Revenue',
    //     revenueInr,
    //     '',
    //     isBold: true,
    //     target: revenueTarget,
    //     inrPercentage: '100.00%',
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'India Direct',
    //     salaryDirectInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'India Indirect',
    //     salaryIndirectInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Occupancy',
    //     occupancyInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'IT',
    //     itInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'G&A',
    //     gAndAInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'US Cost',
    //     usExpensesInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'UK/AUD Cost',
    //     ukAudCostInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'EBITDA',
    //     ebidtaInr,
    //     '',
    //     isBold: true,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Finance C&D',
    //     financeCostDepreciationInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Net PBT',
    //     netProfitBeforeTaxInr,
    //     '',
    //     isBold: true,
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Technomark',
    //     netProfitTechnomarkInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gyaata',
    //     netProfitGyaataInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Pathquest',
    //     netProfitPathquestInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gex India',
    //     netProfitGexIndiaInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Pathquest US',
    //     netProfitPathquestUSInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    //   RevenueItem(
    //     'Gex US',
    //     netProfitGexUSInr,
    //     '',
    //     target: revenueTarget,
    //     inrPercentage: _getMockPercentage(),
    //     usdPercentage: _getMockPercentage(),
    //   ),
    // ];
  }

  String _formatNumber(String value) {
    if (value == '0') return '0';
    return _numberFormat.format(int.parse(value));
  }
}
