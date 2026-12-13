class FarmInfoListModel {
  int? id;
  String? farmerCode;
  String? farmerName;
  String? joiningDate;
  int? clusterId;
  int? branchId;
  int? regionId;
  String? farmsAddress;
  int? status;

  String? clusterName;
  String? branchName;
  String? regionName;

  FarmInfoListModel({
    this.id,
    this.farmerCode,
    this.farmerName,
    this.joiningDate,
    this.clusterId,
    this.branchId,
    this.regionId,
    this.farmsAddress,
    this.status,
    this.clusterName,
    this.branchName,
    this.regionName,
  });

  factory FarmInfoListModel.fromJson(Map<String, dynamic> json) {
    final region = json['region'] ?? {};
    final branch = json['branch'] ?? {};
    final custer = json['cluster'] ?? {};

    return FarmInfoListModel(
      id: json['id'] ?? 0,
      farmerCode: json['farmer_code'] ?? '',
      farmerName: json['farmer_name'] ?? '',
      joiningDate: json['joining_date'] ?? '',
      clusterId: json['cluster_id'] ?? 0,
      branchId: json['branch_id'] ?? branch['id'] ?? 0,
      regionId: json['region_id'] ?? region['id'] ?? 0,
      farmsAddress: json['farms_address'] ?? '',
      status: json['status'] ?? 0,

      clusterName: custer['cluster_name'] ?? '',
      branchName: json['branch_name'] ?? branch['branch_name'] ?? '',
      regionName: json['region_name'] ?? region['region_name'] ?? '',
    );
  }
}
