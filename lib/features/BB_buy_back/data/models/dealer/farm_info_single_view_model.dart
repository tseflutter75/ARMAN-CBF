class FarmSingleViewModel {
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

  FarmSingleViewModel({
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

  factory FarmSingleViewModel.fromJson(Map<String, dynamic> json) {
    final region = json['region'] ?? {};
    final branch = json['branch'] ?? {};
    final dealer = json['cluster'] ?? {};

    return FarmSingleViewModel(
      id: json['id'],
      farmerCode: json['farmer_code'],
      farmerName: json['farmer_name'],
      joiningDate: json['joining_date'],
      clusterId: json['cluster_id'],
      branchId: json['branch_id'],
      regionId: json['region_id'],
      farmsAddress: json['farms_address'],
      status: json['status'],
      clusterName: dealer['cluster_name'] ?? "",
      branchName: branch['branch_name'] ?? "",
      regionName: region['region_name'] ?? "",
    );
  }
}
