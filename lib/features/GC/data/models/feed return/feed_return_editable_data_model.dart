// class FeedReturnEditModel {
//   int? id;
//   int? partyId;
//   int? branchId;
//   int? farmerId;
//   int? itemId;
//   int? saleId;
//   int? status;

//   int? groupId;
//   int? brandId;

//   String? saleDate;
//   String? remarks;
//   String? quantity;

//   String? flockNo;
//   String? farmerName;
//   String? farmerCode;

//   String? itemName;
//   String? itemCode;
//   String? groupName;
//   String? brandName;

//   int? regionId;
//   String? regionName;

//   int? clusterId;
//   String? clusterName;

//   String? branchName;

//   List<FeedReturnEditModel> ReturnItems;
//   List<FeedReturnEditModel> flocks;

//   FeedReturnEditModel({
//     this.id,
//     this.partyId,
//     this.branchId,
//     this.farmerId,
//     this.itemId,
//     this.saleId,
//     this.status,
//     this.groupId,
//     this.brandId,
//     this.saleDate,
//     this.remarks,
//     this.quantity,
//     this.flockNo,
//     this.farmerName,
//     this.farmerCode,
//     this.itemName,
//     this.itemCode,
//     this.groupName,
//     this.brandName,
//     this.regionId,
//     this.regionName,
//     this.clusterId,
//     this.clusterName,
//     this.branchName,
//     this.ReturnItems = const [],
//     this.flocks = const [],
//   });

//   // Main JSON
//   factory FeedReturnEditModel.fromJson(Map<String, dynamic> json) {
//     final Return = json['feed_return'] ?? {};
//     final dropdowns = json['dropdowns'] ?? {};

//     return FeedReturnEditModel(
//       id: int.tryParse(Return['id']?.toString() ?? ''),
//       partyId: int.tryParse(Return['party_id']?.toString() ?? ''),
//       branchId: int.tryParse(Return['branch_id']?.toString() ?? ''),
//       saleDate: Return['sale_date']?.toString() ?? '',
//       remarks: Return['remarks']?.toString() ?? '',
//       status: int.tryParse(Return['status']?.toString() ?? ''),

//       // Existing Return Items
//       ReturnItems: (json['feed_return_items'] as List? ?? [])
//           .map(
//             (e) => FeedReturnEditModel.fromReturnItemJson(
//               Map<String, dynamic>.from(e),
//             ),
//           )
//           .toList(),

//       // Flocks Dropdown
//       flocks: (dropdowns['flocks'] as List? ?? [])
//           .map(
//             (e) =>
//                 FeedReturnEditModel.fromFlockJson(Map<String, dynamic>.from(e)),
//           )
//           .toList(),
//     );
//   }

//   // Return Item JSON
//   factory FeedReturnEditModel.fromReturnItemJson(Map<String, dynamic> json) {
//     return FeedReturnEditModel(
//       id: int.tryParse(json['id']?.toString() ?? ''),
//       itemId: int.tryParse(json['item_id']?.toString() ?? ''),
//       quantity: json['quantity']?.toString() ?? '',
//       partyId: int.tryParse(json['party_id']?.toString() ?? ''),
//       saleId: int.tryParse(json['sale_id']?.toString() ?? ''),
//     );
//   }

//   // Item Dropdown JSON
//   factory FeedReturnEditModel.fromItemJson(Map<String, dynamic> json) {
//     final group = json['group'] ?? {};
//     final brand = json['brand'] ?? {};

//     return FeedReturnEditModel(
//       id: int.tryParse(json['id']?.toString() ?? ''),
//       itemId: int.tryParse(json['id']?.toString() ?? ''),

//       itemName: json['item_name']?.toString() ?? '',
//       itemCode: json['item_code']?.toString() ?? '',

//       groupId: int.tryParse(json['group_id']?.toString() ?? ''),
//       groupName: group['group_name']?.toString() ?? '',

//       brandId: int.tryParse(json['brand_id']?.toString() ?? ''),
//       brandName: brand['brand_name']?.toString() ?? '',
//     );
//   }

//   // Flock JSON
//   factory FeedReturnEditModel.fromFlockJson(Map<String, dynamic> json) {
//     final farmer = json['farmer'] ?? {};
//     final farmInfo = farmer['farm_info'] ?? {};
//     final region = farmer['region'] ?? {};
//     final branch = farmer['branch'] ?? {};
//     final cluster = farmer['cluster'] ?? {};

//     return FeedReturnEditModel(
//       id: int.tryParse(json['id']?.toString() ?? ''),
//       farmerId: int.tryParse(json['farmer_id']?.toString() ?? ''),
//       flockNo: json['flock_no']?.toString() ?? '',

//       farmerName: farmInfo['farmer_name']?.toString() ?? '',
//       farmerCode: farmer['farmer_code']?.toString() ?? '',

//       regionId: int.tryParse(farmer['region_id']?.toString() ?? ''),
//       regionName: region['region_name']?.toString() ?? '',

//       branchId: int.tryParse(farmer['branch_id']?.toString() ?? ''),
//       branchName: branch['branch_name']?.toString() ?? '',

//       clusterId: int.tryParse(farmer['cluster_id']?.toString() ?? ''),
//       clusterName: cluster['cluster_name']?.toString() ?? '',
//     );
//   }
// }

class FeedReturnEditModel {
  // Issue
  int? issueId;
  int? partyId;
  int? issueBranchId;
  int? status;

  String? saleDate;
  String? remarks;

  // Issue Item
  int? issueItemId;
  int? itemId;
  int? issuePartyId;
  int? saleId;
  String? quantity;

  // Flock
  int? flockId;
  String? flockNo;

  // Farmer
  int? farmerId;
  String? farmerCode;

  // Farm Info
  int? farmId;
  String? farmerName;

  // Region
  int? regionId;
  String? regionName;

  // Branch
  int? branchId;
  String? branchName;

  // Cluster
  int? clusterId;
  String? clusterName;

  // Other Item Information
  int? groupId;
  int? brandId;

  String? itemName;
  String? itemCode;
  String? groupName;
  String? brandName;

  List<FeedReturnEditModel> issueItems;
  List<FeedReturnEditModel> flocks;

  FeedReturnEditModel({
    this.issueId,
    this.partyId,
    this.issueBranchId,
    this.status,
    this.saleDate,
    this.remarks,

    this.issueItemId,
    this.itemId,
    this.issuePartyId,
    this.saleId,
    this.quantity,

    this.flockId,
    this.flockNo,

    this.farmerId,
    this.farmerCode,

    this.farmId,
    this.farmerName,

    this.regionId,
    this.regionName,

    this.branchId,
    this.branchName,

    this.clusterId,
    this.clusterName,

    this.groupId,
    this.brandId,
    this.itemName,
    this.itemCode,
    this.groupName,
    this.brandName,

    this.issueItems = const [],
    this.flocks = const [],
  });

  // Main JSON
  factory FeedReturnEditModel.fromJson(Map<String, dynamic> json) {
    final issue = json['feed_return'] ?? {};
    final dropdowns = json['dropdowns'] ?? {};

    return FeedReturnEditModel(
      // Issue
      issueId: int.tryParse(issue['id']?.toString() ?? ''),
      partyId: int.tryParse(issue['party_id']?.toString() ?? ''),
      issueBranchId: int.tryParse(issue['branch_id']?.toString() ?? ''),
      saleDate: issue['sale_date']?.toString() ?? '',
      remarks: issue['remarks']?.toString() ?? '',
      status: int.tryParse(issue['status']?.toString() ?? ''),

      // Issue Items
      issueItems: (json['feed_return_items'] as List? ?? [])
          .map(
            (e) => FeedReturnEditModel.fromIssueItemJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),

      // Flocks Dropdown
      flocks: (dropdowns['flocks'] as List? ?? [])
          .map(
            (e) =>
                FeedReturnEditModel.fromFlockJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
    );
  }

  // Issue Items JSON
  factory FeedReturnEditModel.fromIssueItemJson(Map<String, dynamic> json) {
    return FeedReturnEditModel(
      issueItemId: int.tryParse(json['id']?.toString() ?? ''),
      itemId: int.tryParse(json['item_id']?.toString() ?? ''),
      quantity: json['quantity']?.toString() ?? '',
      issuePartyId: int.tryParse(json['party_id']?.toString() ?? ''),
      saleId: int.tryParse(json['sale_id']?.toString() ?? ''),
    );
  }

  // Flock JSON
  factory FeedReturnEditModel.fromFlockJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};
    final region = farmer['region'] ?? {};
    final branch = farmer['branch'] ?? {};
    final cluster = farmer['cluster'] ?? {};

    return FeedReturnEditModel(
      // Flock
      flockId: int.tryParse(json['id']?.toString() ?? ''),
      flockNo: json['flock_no']?.toString() ?? '',

      // Farmer
      farmerId: int.tryParse(json['farmer_id']?.toString() ?? ''),
      farmerCode: farmer['farmer_code']?.toString() ?? '',

      // Farm Info
      farmId: int.tryParse(farmer['farm_id']?.toString() ?? ''),
      farmerName: farmInfo['farmer_name']?.toString() ?? '',

      // Region
      regionId: int.tryParse(farmer['region_id']?.toString() ?? ''),
      regionName: region['region_name']?.toString() ?? '',

      // Branch
      branchId: int.tryParse(farmer['branch_id']?.toString() ?? ''),
      branchName: branch['branch_name']?.toString() ?? '',

      // Cluster
      clusterId: int.tryParse(farmer['cluster_id']?.toString() ?? ''),
      clusterName: cluster['cluster_name']?.toString() ?? '',
    );
  }
}
