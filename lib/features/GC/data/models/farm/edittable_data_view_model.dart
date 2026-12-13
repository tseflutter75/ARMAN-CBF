class FarmEditableDataView {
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
  FarmEditableDataView({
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

  factory FarmEditableDataView.fromJson(Map<String, dynamic> json) {
    final farm = json['farm_info'] ?? {};

    return FarmEditableDataView(
      id: farm['id'] ?? 0,
      farmerCode: farm['farmer_code'] ?? '',
      farmerName: farm['farmer_name'] ?? '',
      joiningDate: farm['joining_date'] ?? '',
      clusterId: farm['cluster_id'] ?? 0,
      branchId: farm['branch_id'] ?? 0,
      regionId: farm['region_id'] ?? 0,
      farmsAddress: farm['farms_address'] ?? '',
      status: farm['status'] ?? 0,
    );
  }
}
