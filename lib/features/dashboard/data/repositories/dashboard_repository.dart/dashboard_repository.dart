import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:mis/core/api/api.dart';
import 'package:mis/core/session_variables.dart';
import 'package:mis/features/dashboard/data/models/date_range_model.dart';
import 'package:mis/features/dashboard/data/models/last12_month_model.dart';
import 'package:mis/features/dashboard/data/models/month_compare_model.dart';
import 'package:mis/features/dashboard/data/models/single_date_model.dart';

class DashboardRepository {
  API api = API();
  Future getDashboardData(String date) async {
    try {
      Response response = await api.sendRequest.post(
        'api/consolidateddatalistsubmitted',
        data: {'date': date},
        options: Options(
          headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
        ),
      );

      var responseJson = json.decode(response.data.toString());
      return responseJson;
    } catch (e) {
      throw e;
    }
  }

  Future<Last12MonthModel> getDailyData(String date) async {
    // try {
    Response response = await api.sendRequest.get(
      'api/day',
      queryParameters: {'date': date},
      options: Options(
        headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
      ),
    );

    return Last12MonthModel.fromJson(response.data);
    // } catch (e) {
    //   print("Error: $e");
    //   throw e;
    // }
  }

  Future<Last12MonthModel> getDateRangeData(
    String startDate,
    String endDate,
  ) async {
    // try {
    Response response = await api.sendRequest.get(
      'api/range',
      queryParameters: {'startDate': startDate, 'endDate': endDate},
      options: Options(
        headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
      ),
    );
    return Last12MonthModel.fromJson(response.data);
    // } catch (e) {
    //   throw e;
    // }
  }

  Future<Last12MonthModel> getMonthComparisonData(
    String month1,
    String month2,
  ) async {
    // try {
    Response response = await api.sendRequest.get(
      'api/monthCompare',
      queryParameters: {'month1': month1, 'month2': month2},
      options: Options(
        headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
      ),
    );
    return Last12MonthModel.fromJson(response.data);
    // } catch (e) {
    //   throw e;
    // }
  }

  Future<Last12MonthModel> getLast12MonthData(String title) async {
    try {
      Response response = await api.sendRequest.get(
        'api/last12Months',
        // queryParameters: {'metric': title},
        options: Options(
          headers: {'Authorization': 'Bearer ${SessionVariables.accessToken}'},
        ),
      );
      return Last12MonthModel.fromJson(response.data);
    } catch (e) {
      throw e;
    }
  }
}
