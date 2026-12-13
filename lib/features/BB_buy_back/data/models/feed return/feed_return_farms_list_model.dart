// class FeedReturnFarmsListModel {
//   int? flockId;
//   String? flockNo;

//   // farmer
//   int? farmerId;
//   String? farmerCode;

//   // farm info
//   int? farmInfoId;
//   String? farmerName;

//   // cluster
//   int? clusterId;
//   String? clusterName;

//   // branch
//   int? branchId;
//   String? branchName;

//   // region
//   int? regionId;
//   String? regionName;

//   FeedReturnFarmsListModel({
//     this.flockId,
//     this.flockNo,
//     this.farmerId,
//     this.farmerCode,
//     this.farmInfoId,
//     this.farmerName,
//     this.clusterId,
//     this.clusterName,
//     this.branchId,
//     this.branchName,
//     this.regionId,
//     this.regionName,
//   });

//   factory FeedReturnFarmsListModel.fromJson(Map<String, dynamic> json) {
//     final farmer = (json['farmer'] as Map<String, dynamic>?) ?? {};
//     final farmInfo = (farmer['farm_info'] as Map<String, dynamic>?) ?? {};
//     final region = (farmer['region'] as Map<String, dynamic>?) ?? {};
//     final branch = (farmer['branch'] as Map<String, dynamic>?) ?? {};
//     final cluster = (farmer['cluster'] as Map<String, dynamic>?) ?? {};

//     return FeedReturnFarmsListModel(
//       flockId: json['id'] ?? 0,
//       flockNo: json['flock_no'] ?? "",

//       farmerId: farmer['id'] ?? 0,
//       farmerCode: farmer['farmer_code'] ?? "",

//       farmInfoId: farmInfo['id'] ?? 0,
//       farmerName: farmInfo['farmer_name'] ?? '',

//       clusterId: cluster['id'] ?? 0,
//       clusterName: cluster['cluster_name'] ?? '',

//       branchId: branch['id'] ?? 0,
//       branchName: branch['branch_name'] ?? '',

//       regionId: region['id'] ?? 0,
//       regionName: region['region_name'] ?? '',
//     );
//   }
// }

class FeedReturnFarmsListModel {
  int? flockId;
  String? flockNo;

  // farmer
  int? farmerId;
  String? farmerCode;

  // farm info
  int? farmInfoId;
  String? farmerName;

  // cluster
  int? clusterId;
  String? clusterName;

  // branch
  int? branchId;
  String? branchName;

  // region
  int? regionId;
  String? regionName;

  FeedReturnFarmsListModel({
    this.flockId,
    this.flockNo,
    this.farmerId,
    this.farmerCode,
    this.farmInfoId,
    this.farmerName,
    this.clusterId,
    this.clusterName,
    this.branchId,
    this.branchName,
    this.regionId,
    this.regionName,
  });

  factory FeedReturnFarmsListModel.fromJson(Map<String, dynamic> json) {
    final farmer = (json['farmer'] as Map<String, dynamic>?) ?? {};
    final farmInfo = (farmer['farm_info'] as Map<String, dynamic>?) ?? {};
    final region = (farmer['region'] as Map<String, dynamic>?) ?? {};
    final branch = (farmer['branch'] as Map<String, dynamic>?) ?? {};
    final cluster = (farmer['cluster'] as Map<String, dynamic>?) ?? {};

    return FeedReturnFarmsListModel(
      flockId: json['id'] ?? 0,
      flockNo: json['flock_no'] ?? "",

      farmerId: farmer['id'] ?? 0,
      farmerCode: farmer['farmer_code'] ?? "",

      farmInfoId: farmInfo['id'] ?? 0,
      farmerName: farmInfo['farmer_name'] ?? '',

      clusterId: cluster['id'] ?? 0,
      clusterName: cluster['cluster_name'] ?? '',

      branchId: branch['id'] ?? 0,
      branchName: branch['branch_name'] ?? '',

      regionId: region['id'] ?? 0,
      regionName: region['region_name'] ?? '',
    );
  }
}
