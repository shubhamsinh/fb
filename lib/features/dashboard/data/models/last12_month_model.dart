// class Last12MonthModel {
//   Last12MonthModel({required this.success, required this.data});
//   late final bool success;
//   late final List<Last12MonthDataModel> data;

//   Last12MonthModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     data =
//         List.from(
//           json['data'],
//         ).map((e) => Last12MonthDataModel.fromJson(e)).toList();
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['success'] = success;
//     _data['data'] = data.map((e) => e.toJson()).toList();
//     return _data;
//   }
// }

// class Last12MonthDataModel {
//   Last12MonthDataModel({
//     required this.month,
//     required this.revenue,
//     required this.salaryDirect,
//     required this.salaryIndirect,
//     required this.usExpenses,
//     required this.conversionRate,
//     required this.indiaDirectStaff,
//     required this.indiaIndirectStaff,
//     required this.occupancy,
//     required this.it,
//     required this.ga,
//     required this.ukAudCost,
//     required this.ebidta,
//     required this.financeCostDepreciation,
//     required this.netProfitBeforeTax,
//     required this.netProfitTechnomark,
//     required this.netProfitGyaata,
//     required this.netProfitPathquest,
//     required this.netProfitGexIndia,
//     required this.netProfitPathquestUS,
//     required this.netProfitGexUS,
//     required this.netProfitGroupCompanies,
//     required this.submitted,
//   });
//   late final String month;
//   late final int revenue;
//   late final int salaryDirect;
//   late final int salaryIndirect;
//   late final int usExpenses;
//   late final double? conversionRate;
//   late final int indiaDirectStaff;
//   late final int indiaIndirectStaff;
//   late final int occupancy;
//   late final int it;
//   late final int ga;
//   late final int ukAudCost;
//   late final int ebidta;
//   late final int financeCostDepreciation;
//   late final int netProfitBeforeTax;
//   late final int netProfitTechnomark;
//   late final int netProfitGyaata;
//   late final int netProfitPathquest;
//   late final int netProfitGexIndia;
//   late final int netProfitPathquestUS;
//   late final int netProfitGexUS;
//   late final int netProfitGroupCompanies;
//   late final int submitted;

//   Last12MonthDataModel.fromJson(Map<String, dynamic> json) {
//     month = json['month'];
//     revenue = json['revenue'];
//     salaryDirect = json['salaryDirect'];
//     salaryIndirect = json['salaryIndirect'];
//     usExpenses = json['usExpenses'];
//     conversionRate = json['conversionRate'];
//     indiaDirectStaff = json['indiaDirectStaff'];
//     indiaIndirectStaff = json['indiaIndirectStaff'];
//     occupancy = json['occupancy'];
//     it = json['it'];
//     ga = json['ga'];
//     ukAudCost = json['ukAudCost'];
//     ebidta = json['ebidta'];
//     financeCostDepreciation = json['financeCostDepreciation'];
//     netProfitBeforeTax = json['netProfitBeforeTax'];
//     netProfitTechnomark = json['netProfitTechnomark'];
//     netProfitGyaata = json['netProfitGyaata'];
//     netProfitPathquest = json['netProfitPathquest'];
//     netProfitGexIndia = json['netProfitGexIndia'];
//     netProfitPathquestUS = json['netProfitPathquestUS'];
//     netProfitGexUS = json['netProfitGexUS'];
//     netProfitGroupCompanies = json['netProfitGroupCompanies'];
//     submitted = json['submitted'];
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['month'] = month;
//     _data['revenue'] = revenue;
//     _data['salaryDirect'] = salaryDirect;
//     _data['salaryIndirect'] = salaryIndirect;
//     _data['usExpenses'] = usExpenses;
//     _data['conversionRate'] = conversionRate;
//     _data['indiaDirectStaff'] = indiaDirectStaff;
//     _data['indiaIndirectStaff'] = indiaIndirectStaff;
//     _data['occupancy'] = occupancy;
//     _data['it'] = it;
//     _data['ga'] = ga;
//     _data['ukAudCost'] = ukAudCost;
//     _data['ebidta'] = ebidta;
//     _data['financeCostDepreciation'] = financeCostDepreciation;
//     _data['netProfitBeforeTax'] = netProfitBeforeTax;
//     _data['netProfitTechnomark'] = netProfitTechnomark;
//     _data['netProfitGyaata'] = netProfitGyaata;
//     _data['netProfitPathquest'] = netProfitPathquest;
//     _data['netProfitGexIndia'] = netProfitGexIndia;
//     _data['netProfitPathquestUS'] = netProfitPathquestUS;
//     _data['netProfitGexUS'] = netProfitGexUS;
//     _data['netProfitGroupCompanies'] = netProfitGroupCompanies;
//     _data['submitted'] = submitted;
//     return _data;
//   }

//   int getField(String fieldName) {
//     switch (fieldName) {
//       case 'Revenue':
//         return revenue;
//       case 'India Direct':
//         return indiaDirectStaff;
//       case 'India Indirect':
//         return indiaIndirectStaff;
//       case 'Occupancy':
//         return occupancy;
//       case 'IT':
//         return it;
//       case 'G&A':
//         return ga;
//       case 'US Cost':
//         return usExpenses;
//       case 'UK/AUD Cost':
//         return ukAudCost;
//       case 'EBITDA':
//         return ebidta;
//       case 'Finance C&D':
//         return financeCostDepreciation;
//       case 'Net PBT':
//         return netProfitBeforeTax;
//       case 'Technomark':
//         return netProfitTechnomark;
//       case 'Gyaata':
//         return netProfitGyaata;
//       case 'Pathquest':
//         return netProfitPathquest;
//       case 'Gex India':
//         return netProfitGexIndia;
//       case 'Pathquest US':
//         return netProfitPathquestUS;
//       case 'Gex US':
//         return netProfitGexUS;
//       case 'NP Group':
//         return netProfitGroupCompanies;
//       default:
//         return 0;
//     }
//   }
// }

class Last12MonthModel {
  Last12MonthModel({required this.success, required this.data});
  late final bool success;
  late final List<Last12MonthDataModel> data;

  Last12MonthModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data =
        List.from(
          json['data'],
        ).map((e) => Last12MonthDataModel.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['success'] = success;
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Last12MonthDataModel {
  Last12MonthDataModel({
    required this.particular,
    required this.target,
    required this.isBold,
    required this.data,
  });
  late final String particular;
  late final int target;
  late final bool isBold;
  late final List<Data> data;

  Last12MonthDataModel.fromJson(Map<String, dynamic> json) {
    particular = json['particular'];
    target = json['target'];
    isBold = json['isBold'];
    data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['particular'] = particular;
    _data['target'] = target;
    _data['isBold'] = isBold;
    _data['data'] = data.map((e) => e.toJson()).toList();
    return _data;
  }
}

class Data {
  Data({required this.date, required this.value, required this.percentage});
  late final String date;
  late final double value;
  late final double percentage;

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    value = double.tryParse(json['value'].toString()) ?? json['value'];
    percentage =
        double.tryParse(json['percentage'].toString()) ?? json['percentage'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['date'] = date;
    _data['value'] = value;
    _data['percentage'] = percentage;
    return _data;
  }
}
