class ShedFarmsListModel {
  int? id;
  String? farmerName;
  String? farmerCode;
  int? clusterId;
  int? branchId;
  int? regionId;

  int? clusterModelId;
  String? clusterName;

  int? branchModelId;
  String? branchName;

  int? regionModelId;
  String? regionName;

  ShedFarmsListModel({
    this.id,
    this.farmerName,
    this.farmerCode,
    this.clusterId,
    this.branchId,
    this.regionId,
    this.clusterModelId,
    this.clusterName,
    this.branchModelId,
    this.branchName,
    this.regionModelId,
    this.regionName,
  });

  factory ShedFarmsListModel.fromJson(Map<String, dynamic> json) {
    final cluster = json['cluster'] ?? {};
    final branch = json['branch'] ?? {};
    final region = json['region'] ?? {};

    return ShedFarmsListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmerName: json['farmer_name']?.toString() ?? '',
      farmerCode: json['farmer_code']?.toString() ?? '',
      clusterId: int.tryParse(json['cluster_id']?.toString() ?? ''),
      branchId: int.tryParse(json['branch_id']?.toString() ?? ''),
      regionId: int.tryParse(json['region_id']?.toString() ?? ''),

      clusterModelId: int.tryParse(cluster['id']?.toString() ?? ''),
      clusterName: cluster['cluster_name']?.toString() ?? '',

      branchModelId: int.tryParse(branch['id']?.toString() ?? ''),
      branchName: branch['branch_name']?.toString() ?? '',

      regionModelId: int.tryParse(region['id']?.toString() ?? ''),
      regionName: region['region_name']?.toString() ?? '',
    );
  }
}
