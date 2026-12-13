class ShedInfoListModel {
  int? id;
  int? farmId;
  String? farmerCode;
  int? shedCapacity;
  String? joiningDate;
  int? clusterId;
  int? branchId;
  int? regionId;
  int? status;

  String? clusterName;
  String? branchName;
  String? regionName;

  String? farmerName;

  ShedInfoListModel({
    this.id,
    this.farmId,
    this.farmerCode,
    this.shedCapacity,
    this.joiningDate,
    this.clusterId,
    this.branchId,
    this.regionId,
    this.status,
    this.clusterName,
    this.branchName,
    this.regionName,
    this.farmerName,
  });

  factory ShedInfoListModel.fromJson(Map<String, dynamic> json) {
    final cluster = json['cluster'] ?? {};
    final branch = json['branch'] ?? {};
    final region = json['region'] ?? {};
    final farm = json['farm_info'] ?? {};

    return ShedInfoListModel(
      id: json['id'] ?? 0,
      farmId: json['farm_id'] ?? 0,
      farmerCode: json['farmer_code'] ?? '',
      shedCapacity: json['shed_capacity'] ?? 0,
      joiningDate: json['joining_date'] ?? '',
      clusterId: json['cluster_id'] ?? cluster['id'] ?? 0,
      branchId: json['branch_id'] ?? branch['id'] ?? 0,
      regionId: json['region_id'] ?? region['id'] ?? 0,
      status: json['status'] ?? 0,

      clusterName: cluster['cluster_name'] ?? '',
      branchName: branch['branch_name'] ?? '',
      regionName: region['region_name'] ?? '',

      farmerName: farm['farmer_name'] ?? '',
    );
  }
}
