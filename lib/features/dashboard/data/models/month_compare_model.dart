class MonthCompareModel {
  MonthCompareModel({required this.success, required this.data});
  late final bool success;
  late final MonthCompareDataModel data;

  MonthCompareModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = MonthCompareDataModel.fromJson(json['data']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['success'] = success;
    _data['data'] = data.toJson();
    return _data;
  }
}

class MonthCompareDataModel {
  MonthCompareDataModel({required this.month1, required this.month2});
  late final Month1 month1;
  late final Month2 month2;

  MonthCompareDataModel.fromJson(Map<String, dynamic> json) {
    month1 = Month1.fromJson(json['month1']);
    month2 = Month2.fromJson(json['month2']);
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['month1'] = month1.toJson();
    _data['month2'] = month2.toJson();
    return _data;
  }
}

class Month1 {
  Month1({
    required this.month,
    required this.revenue,
    required this.salaryDirect,
    required this.salaryIndirect,
    required this.usExpenses,
    required this.conversionRate,
    required this.indiaDirectStaff,
    required this.indiaIndirectStaff,
    required this.occupancy,
    required this.it,
    required this.ga,
    required this.ukAudCost,
    required this.ebidta,
    required this.financeCostDepreciation,
    required this.netProfitBeforeTax,
    required this.netProfitTechnomark,
    required this.netProfitGyaata,
    required this.netProfitPathquest,
    required this.netProfitGexIndia,
    required this.netProfitPathquestUS,
    required this.netProfitGexUS,
    required this.netProfitGroupCompanies,
    required this.submitted,
  });
  late final String month;
  late final int revenue;
  late final int salaryDirect;
  late final int salaryIndirect;
  late final int usExpenses;
  late final double conversionRate;
  late final int indiaDirectStaff;
  late final int indiaIndirectStaff;
  late final int occupancy;
  late final int it;
  late final int ga;
  late final int ukAudCost;
  late final int ebidta;
  late final int financeCostDepreciation;
  late final int netProfitBeforeTax;
  late final int netProfitTechnomark;
  late final int netProfitGyaata;
  late final int netProfitPathquest;
  late final int netProfitGexIndia;
  late final int netProfitPathquestUS;
  late final int netProfitGexUS;
  late final int netProfitGroupCompanies;
  late final int submitted;

  Month1.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    revenue = json['revenue'];
    salaryDirect = json['salaryDirect'];
    salaryIndirect = json['salaryIndirect'];
    usExpenses = json['usExpenses'];
    conversionRate = json['conversionRate'];
    indiaDirectStaff = json['indiaDirectStaff'];
    indiaIndirectStaff = json['indiaIndirectStaff'];
    occupancy = json['occupancy'];
    it = json['it'];
    ga = json['ga'];
    ukAudCost = json['ukAudCost'];
    ebidta = json['ebidta'];
    financeCostDepreciation = json['financeCostDepreciation'];
    netProfitBeforeTax = json['netProfitBeforeTax'];
    netProfitTechnomark = json['netProfitTechnomark'];
    netProfitGyaata = json['netProfitGyaata'];
    netProfitPathquest = json['netProfitPathquest'];
    netProfitGexIndia = json['netProfitGexIndia'];
    netProfitPathquestUS = json['netProfitPathquestUS'];
    netProfitGexUS = json['netProfitGexUS'];
    netProfitGroupCompanies = json['netProfitGroupCompanies'];
    submitted = json['submitted'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['month'] = month;
    _data['revenue'] = revenue;
    _data['salaryDirect'] = salaryDirect;
    _data['salaryIndirect'] = salaryIndirect;
    _data['usExpenses'] = usExpenses;
    _data['conversionRate'] = conversionRate;
    _data['indiaDirectStaff'] = indiaDirectStaff;
    _data['indiaIndirectStaff'] = indiaIndirectStaff;
    _data['occupancy'] = occupancy;
    _data['it'] = it;
    _data['ga'] = ga;
    _data['ukAudCost'] = ukAudCost;
    _data['ebidta'] = ebidta;
    _data['financeCostDepreciation'] = financeCostDepreciation;
    _data['netProfitBeforeTax'] = netProfitBeforeTax;
    _data['netProfitTechnomark'] = netProfitTechnomark;
    _data['netProfitGyaata'] = netProfitGyaata;
    _data['netProfitPathquest'] = netProfitPathquest;
    _data['netProfitGexIndia'] = netProfitGexIndia;
    _data['netProfitPathquestUS'] = netProfitPathquestUS;
    _data['netProfitGexUS'] = netProfitGexUS;
    _data['netProfitGroupCompanies'] = netProfitGroupCompanies;
    _data['submitted'] = submitted;
    return _data;
  }
}

class Month2 {
  Month2({
    required this.month,
    required this.revenue,
    required this.salaryDirect,
    required this.salaryIndirect,
    required this.usExpenses,
    required this.conversionRate,
    required this.indiaDirectStaff,
    required this.indiaIndirectStaff,
    required this.occupancy,
    required this.it,
    required this.ga,
    required this.ukAudCost,
    required this.ebidta,
    required this.financeCostDepreciation,
    required this.netProfitBeforeTax,
    required this.netProfitTechnomark,
    required this.netProfitGyaata,
    required this.netProfitPathquest,
    required this.netProfitGexIndia,
    required this.netProfitPathquestUS,
    required this.netProfitGexUS,
    required this.netProfitGroupCompanies,
    required this.submitted,
  });
  late final String month;
  late final int revenue;
  late final int salaryDirect;
  late final int salaryIndirect;
  late final int usExpenses;
  late final double conversionRate;
  late final int indiaDirectStaff;
  late final int indiaIndirectStaff;
  late final int occupancy;
  late final int it;
  late final int ga;
  late final int ukAudCost;
  late final int ebidta;
  late final int financeCostDepreciation;
  late final int netProfitBeforeTax;
  late final int netProfitTechnomark;
  late final int netProfitGyaata;
  late final int netProfitPathquest;
  late final int netProfitGexIndia;
  late final int netProfitPathquestUS;
  late final int netProfitGexUS;
  late final int netProfitGroupCompanies;
  late final int submitted;

  Month2.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    revenue = json['revenue'];
    salaryDirect = json['salaryDirect'];
    salaryIndirect = json['salaryIndirect'];
    usExpenses = json['usExpenses'];
    conversionRate = json['conversionRate'];
    indiaDirectStaff = json['indiaDirectStaff'];
    indiaIndirectStaff = json['indiaIndirectStaff'];
    occupancy = json['occupancy'];
    it = json['it'];
    ga = json['ga'];
    ukAudCost = json['ukAudCost'];
    ebidta = json['ebidta'];
    financeCostDepreciation = json['financeCostDepreciation'];
    netProfitBeforeTax = json['netProfitBeforeTax'];
    netProfitTechnomark = json['netProfitTechnomark'];
    netProfitGyaata = json['netProfitGyaata'];
    netProfitPathquest = json['netProfitPathquest'];
    netProfitGexIndia = json['netProfitGexIndia'];
    netProfitPathquestUS = json['netProfitPathquestUS'];
    netProfitGexUS = json['netProfitGexUS'];
    netProfitGroupCompanies = json['netProfitGroupCompanies'];
    submitted = json['submitted'];
  }

  Map<String, dynamic> toJson() {
    final _data = <String, dynamic>{};
    _data['month'] = month;
    _data['revenue'] = revenue;
    _data['salaryDirect'] = salaryDirect;
    _data['salaryIndirect'] = salaryIndirect;
    _data['usExpenses'] = usExpenses;
    _data['conversionRate'] = conversionRate;
    _data['indiaDirectStaff'] = indiaDirectStaff;
    _data['indiaIndirectStaff'] = indiaIndirectStaff;
    _data['occupancy'] = occupancy;
    _data['it'] = it;
    _data['ga'] = ga;
    _data['ukAudCost'] = ukAudCost;
    _data['ebidta'] = ebidta;
    _data['financeCostDepreciation'] = financeCostDepreciation;
    _data['netProfitBeforeTax'] = netProfitBeforeTax;
    _data['netProfitTechnomark'] = netProfitTechnomark;
    _data['netProfitGyaata'] = netProfitGyaata;
    _data['netProfitPathquest'] = netProfitPathquest;
    _data['netProfitGexIndia'] = netProfitGexIndia;
    _data['netProfitPathquestUS'] = netProfitPathquestUS;
    _data['netProfitGexUS'] = netProfitGexUS;
    _data['netProfitGroupCompanies'] = netProfitGroupCompanies;
    _data['submitted'] = submitted;
    return _data;
  }
}
