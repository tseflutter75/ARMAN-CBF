class FeedIssueFilterModel {
  int? id;
  int? farmerId;
  String? flockNo;
  String? agreementType;

  int? farmId;
  String? farmerCode;

  int? regionId;
  String? regionName;

  int? branchId;
  String? branchName;

  int? clusterId;
  String? clusterName;

  int? farmInfoId;
  String? farmerName;

  FeedIssueFilterModel({
    this.id,
    this.farmerId,
    this.flockNo,
    this.agreementType,
    this.farmId,
    this.farmerCode,
    this.regionId,
    this.regionName,
    this.branchId,
    this.branchName,
    this.clusterId,
    this.clusterName,
    this.farmInfoId,
    this.farmerName,
  });

  factory FeedIssueFilterModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};
    final region = farmer['region'] ?? {};
    final branch = farmer['branch'] ?? {};
    final cluster = farmer['cluster'] ?? {};

    return FeedIssueFilterModel(
      id: json['id'],
      farmerId: json['farmer_id'],
      flockNo: json['flock_no'],
      agreementType: json['agreement_type'],

      farmId: farmer['farm_id'],
      farmerCode: farmer['farmer_code'],

      regionId: farmer['region_id'],
      regionName: region['region_name'],

      branchId: farmer['branch_id'],
      branchName: branch['branch_name'],

      clusterId: farmer['cluster_id'],
      clusterName: cluster['cluster_name'],

      farmInfoId: farmInfo['id'],
      farmerName: farmInfo['farmer_name'],
    );
  }
}
