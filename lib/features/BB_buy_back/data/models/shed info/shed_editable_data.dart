class ShedEditableDataView {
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

  String? farmName;

  ShedEditableDataView({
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
    this.farmName,
  });

  factory ShedEditableDataView.fromJson(Map<String, dynamic> json) {
    final shed = json['shed_info'] ?? {};

    return ShedEditableDataView(
      id: shed['id'] ?? 0,
      farmId: shed['farm_id'] ?? 0,
      farmerCode: shed['farmer_code'] ?? '',
      shedCapacity: shed['shed_capacity'] ?? 0,
      joiningDate: shed['joining_date'] ?? '',
      clusterId: shed['cluster_id'] ?? 0,
      branchId: shed['branch_id'] ?? 0,
      regionId: shed['region_id'] ?? 0,
      status: shed['status'] ?? 0,
    );
  }
}
