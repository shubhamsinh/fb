import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:mis/core/theme/app_colors.dart';
import 'package:mis/features/dashboard/logic/cubits/dashboard_cubit/dashboard_cubit.dart';
import 'package:mis/features/dashboard/logic/cubits/dashboard_cubit/dashboard_state.dart';
import 'package:intl/intl.dart';
import 'package:mis/features/dashboard/presentation/screens/chart_screen.dart';
import 'package:mis/features/dashboard/presentation/screens/setting_screen.dart';
import 'package:mis/features/dashboard/presentation/widgets/bottom_sheet.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

// --- Data Models ---
// This model is kept separate as it is a pure data class.
class RevenueItem {
  final String heads;
  final String inr;
  final String usd;
  final String target;
  final bool isBold;
  final String? inrPercentage;
  final String? usdPercentage;

  RevenueItem({
    required this.heads,
    required this.inr,
    required this.usd,
    required this.target,
    this.isBold = false,
    this.inrPercentage,
    this.usdPercentage,
  });
}

// --- Data Sources for Tables ---
class RevenueDataSource extends DataGridSource {
  final List<RevenueItem> revenueData;
  List<DataGridRow> _revenueGridData = [];

  RevenueDataSource({required this.revenueData}) {
    _revenueGridData =
        revenueData
            .map<DataGridRow>(
              (e) => DataGridRow(
                cells: [
                  DataGridCell<RevenueItem>(columnName: 'heads', value: e),
                  DataGridCell<RevenueItem>(columnName: 'target', value: e),
                  DataGridCell<RevenueItem>(columnName: 'inr', value: e),
                  DataGridCell<RevenueItem>(columnName: 'usd', value: e),
                ],
              ),
            )
            .toList();
  }

  @override
  List<DataGridRow> get rows => _revenueGridData;

  @override
  DataGridRowAdapter buildRow(DataGridRow row) {
    final revenueItem = row.getCells().first.value as RevenueItem;
    final int index = _revenueGridData.indexOf(row);

    // Determine percentage color
    Color inrPercentageColor = Colors.black54;
    Color usdPercentageColor = Colors.black54;

    if (revenueItem.inrPercentage != null) {
      final inrValue = double.tryParse(
        revenueItem.inrPercentage!.replaceAll('%', '').trim(),
      );
      if (inrValue != null) {
        inrPercentageColor =
            inrValue >= 0 ? Colors.green.shade700 : Colors.red.shade700;
      }
    }

    if (revenueItem.usdPercentage != null) {
      final usdValue = double.tryParse(
        revenueItem.usdPercentage!.replaceAll('%', '').trim(),
      );
      if (usdValue != null) {
        usdPercentageColor =
            usdValue >= 0 ? Colors.green.shade700 : Colors.red.shade700;
      }
    }

    return DataGridRowAdapter(
      cells: [
        // Particulars Column
        InkWell(
          onTap: () {
            Get.to(() => ChartScreen(title: revenueItem.heads));
          },
          child: Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 8.0,
            ),
            decoration: BoxDecoration(
              color: index.isEven ? Colors.white : Colors.blue.shade50,
            ),
            child: Text(
              revenueItem.heads,
              style: TextStyle(
                fontWeight:
                    revenueItem.isBold ? FontWeight.bold : FontWeight.normal,
                fontSize: 15,
                color: AppColors.textColor,
              ),
            ),
          ),
        ),
        // Target Column
        Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: index.isEven ? Colors.white : Colors.blue.shade50,
          ),
          child: Text(
            revenueItem.target,
            style: TextStyle(
              fontWeight:
                  revenueItem.isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: 15,
              color: AppColors.textColor,
            ),
          ),
        ),
        // INR Column
        Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: index.isEven ? Colors.white : Colors.blue.shade50,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                revenueItem.inr,
                style: TextStyle(
                  fontWeight:
                      revenueItem.isBold ? FontWeight.bold : FontWeight.normal,
                  fontSize: 15,
                  color: AppColors.textColor,
                ),
              ),
              if (revenueItem.inrPercentage != null)
                Text(
                  revenueItem.inrPercentage!,
                  style: TextStyle(
                    fontSize: 12,
                    color: inrPercentageColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
        // USD Column
        Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: index.isEven ? Colors.white : Colors.blue.shade50,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                revenueItem.usd,
                style: TextStyle(
                  fontWeight:
                      revenueItem.isBold ? FontWeight.bold : FontWeight.normal,
                  fontSize: 15,
                  color: AppColors.textColor,
                ),
              ),
              if (revenueItem.usdPercentage != null)
                Text(
                  revenueItem.usdPercentage!,
                  style: TextStyle(
                    fontSize: 12,
                    color: usdPercentageColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class DashboardScreen extends StatelessWidget {
  DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DashboardCubit>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.black),
        foregroundColor: AppColors.black,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: BottomSheetWidget(
                        selectedFilterIndex: cubit.selectedFilterIndex,
                        onFilterSelected: (index) {
                          cubit.updateFilterSelection(index);
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                );
              },
              // Refined Filter Container
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Color(0xFFf1f8ff),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderColor, width: 1),
                ),
                child: Icon(Icons.filter_alt_outlined),
              ),

              // child: Container(
              //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              //   decoration: BoxDecoration(
              //     color: Color(0xFFf1f8ff),
              //     borderRadius: BorderRadius.circular(12),
              //     border: Border.all(color: AppColors.borderColor, width: 1),
              //   ),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       BlocBuilder<DashboardCubit, DashboardState>(
              //         builder: (context, state) {
              //           return Text(
              //             cubit.filters[cubit.selectedFilterIndex] ?? '',
              //             style: const TextStyle(
              //               fontWeight: FontWeight.w600, // Slightly bolder
              //               fontSize: 16,
              //               color: Colors.black87, // Darker gray
              //             ),
              //             overflow: TextOverflow.ellipsis,
              //             maxLines: 1,
              //           );
              //         },
              //       ),
              //       const SizedBox(width: 4),
              //       const Icon(
              //         Icons.keyboard_arrow_down,
              //         size: 22,
              //         color: AppColors.textColor,
              //       ),
              //     ],
              //   ),
              // ),
            ),
            // const Spacer(),
            SizedBox(width: 10),
            Expanded(
              flex: 1,
              child: BlocBuilder<DashboardCubit, DashboardState>(
                builder: (context, state) {
                  if (state is DashboardLoaded) {
                    return _buildDateSelector(context, state);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => SettingScreen());
            },
            icon: const Icon(Icons.manage_accounts, color: AppColors.black),
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is DashboardError) {
            return Center(child: Text(state.message));
          }
          if (state is DashboardLoaded) {
            final revenueDataSource = RevenueDataSource(
              revenueData: state.revenueItems,
            );
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    // _buildDateSelector(context, state),
                    const SizedBox(height: 8),
                    _buildRevenueTable(context, revenueDataSource, state),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  // Unified Date Selector Widget
  Widget _buildDateSelector(BuildContext context, DashboardLoaded state) {
    final cubit = context.read<DashboardCubit>();
    if (cubit.selectedFilterIndex == 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
        decoration: BoxDecoration(
          color: const Color(0xFFf1f8ff),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderColor, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          // mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                cubit.fetchPreviousDayData();
              },
              icon: const Icon(Icons.chevron_left_rounded, size: 28),
              color: AppColors.textColor,
            ),
            GestureDetector(
              onTap: () => cubit.selectDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  DateFormat('dd-MM-yyyy').format(state.selectedDate),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                    color: AppColors.textColor,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed:
                  state.selectedDate.isBefore(
                        DateTime.now().subtract(const Duration(days: 1)),
                      )
                      ? () => cubit.fetchNextDayData()
                      : null,
              icon: Icon(
                Icons.chevron_right_rounded,
                size: 28,
                color:
                    state.selectedDate.isBefore(
                          DateTime.now().subtract(const Duration(days: 1)),
                        )
                        ? AppColors.textColor
                        : AppColors.borderColor,
              ),
            ),
          ],
        ),
      );
    } else {
      // Date Range or Month Range selector
      return GestureDetector(
        onTap: () {
          if (cubit.selectedFilterIndex == 1) {
            cubit.selectDateRange(context);
          } else {
            cubit.openMonthPicker(context);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: AppColors.borderColor),
            color: const Color(0xFFf1f8ff),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            // mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.calendar_today,
                size: 18,
                color: Colors.blueGrey,
              ),
              const SizedBox(width: 10),
              if (cubit.selectedFilterIndex == 1)
                Text(
                  '${DateFormat('dd MMM yyyy').format(state.startDate)}  -  ${DateFormat('dd MMM yyyy').format(state.endDate)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              if (cubit.selectedFilterIndex == 2)
                Text(
                  '${state.selectedMonth1}  -  ${state.selectedMonth2}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
            ],
          ),
        ),
      );
    }
  }

  Widget _buildRevenueTable(
    BuildContext context,
    RevenueDataSource revenueDataSource,
    DashboardLoaded state,
  ) {
    final double rowHeight = 60;
    final double tableHeight = 45 + rowHeight * state.revenueItems.length;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: SfDataGridTheme(
          data: SfDataGridThemeData(
            headerColor: AppColors.primaryColor,
            rowHoverColor: Colors.blueGrey,
          ),
          child: SizedBox(
            height: tableHeight,
            child: SfDataGrid(
              source: revenueDataSource,
              columnWidthMode: ColumnWidthMode.fill,
              headerRowHeight: 55,
              rowHeight: rowHeight,
              allowColumnsResizing: true,
              headerGridLinesVisibility: GridLinesVisibility.horizontal,
              gridLinesVisibility:
                  GridLinesVisibility.horizontal, // Only horizontal lines
              verticalScrollPhysics: const NeverScrollableScrollPhysics(),
              columns: <GridColumn>[
                GridColumn(
                  columnName: 'heads',
                  label: Container(
                    alignment:
                        Alignment.centerLeft, // Align header text to left
                    padding: const EdgeInsets.only(
                      left: 10,
                    ), // Add padding for better alignment
                    child: const Text(
                      'Particulars',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.white,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
                GridColumn(
                  columnName: 'target',
                  width: 90,
                  label: Container(
                    alignment: Alignment.center,
                    child: const Text(
                      "Target",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                GridColumn(
                  columnName: 'inr',
                  width: 100,
                  label: Container(
                    alignment: Alignment.center,
                    child: Text(
                      state.selectedFilterName == 1
                          ? 'Value'
                          : state.column1Name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                GridColumn(
                  columnName: 'usd',
                  width:
                      state.selectedFilterName == 1
                          ? 0
                          : 100, // Correctly handle visibility
                  label: Container(
                    alignment: Alignment.center,
                    child: Text(
                      state.column2Name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
