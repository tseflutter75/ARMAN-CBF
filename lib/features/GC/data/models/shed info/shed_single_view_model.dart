class ShedSingleViewModel {
  int? id;
  String? farmerCode;
  int? shedCapacity;
  int? farmId;
  String? joiningDate;
  int? clusterId;
  int? branchId;
  int? regionId;
  int? status;

  String? clusterName;
  String? branchName;
  String? regionName;
  String? farmerName;

  double? farmlat;
  double? farmlong;

  ShedSingleViewModel({
    this.id,
    this.farmerCode,
    this.shedCapacity,
    this.farmId,
    this.joiningDate,
    this.clusterId,
    this.branchId,
    this.regionId,
    this.status,
    this.clusterName,
    this.branchName,
    this.regionName,
    this.farmerName,
    this.farmlat,
    this.farmlong,
  });

  factory ShedSingleViewModel.fromJson(Map<String, dynamic> json) {
    final region = json['region'] ?? {};
    final branch = json['branch'] ?? {};
    final dealer = json['cluster'] ?? {};
    final farm = json['farm_info'] ?? {};

    return ShedSingleViewModel(
      id: json['id'],
      farmerCode: json['farmer_code'],
      shedCapacity: json['shed_capacity'],
      farmId: json['farm_id'],
      joiningDate: json['joining_date'],
      clusterId: json['cluster_id'],
      branchId: json['branch_id'],
      regionId: json['region_id'],
      status: json['status'],

      clusterName: dealer['cluster_name'] ?? "",
      branchName: branch['branch_name'] ?? "",
      regionName: region['region_name'] ?? "",
      farmerName: farm['farmer_name'] ?? " ",
      farmlat: double.tryParse(json['farm_latitude']?.toString() ?? '0.0'),
      farmlong: double.tryParse(json['farm_longitude']?.toString() ?? '0.0'),
    );
  }
}
