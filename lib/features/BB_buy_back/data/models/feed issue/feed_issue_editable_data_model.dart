class FeedIssueEditModel {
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

  List<FeedIssueEditModel> issueItems;
  List<FeedIssueEditModel> flocks;

  FeedIssueEditModel({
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
  factory FeedIssueEditModel.fromJson(Map<String, dynamic> json) {
    final issue = json['issue'] ?? {};
    final dropdowns = json['dropdowns'] ?? {};

    return FeedIssueEditModel(
      // Issue
      issueId: int.tryParse(issue['id']?.toString() ?? ''),
      partyId: int.tryParse(issue['party_id']?.toString() ?? ''),
      issueBranchId: int.tryParse(issue['branch_id']?.toString() ?? ''),
      saleDate: issue['sale_date']?.toString() ?? '',
      remarks: issue['remarks']?.toString() ?? '',
      status: int.tryParse(issue['status']?.toString() ?? ''),

      // Issue Items
      issueItems: (json['issue_items'] as List? ?? [])
          .map(
            (e) => FeedIssueEditModel.fromIssueItemJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),

      // Flocks Dropdown
      flocks: (dropdowns['flocks'] as List? ?? [])
          .map(
            (e) =>
                FeedIssueEditModel.fromFlockJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
    );
  }

  // Issue Items JSON
  factory FeedIssueEditModel.fromIssueItemJson(Map<String, dynamic> json) {
    return FeedIssueEditModel(
      issueItemId: int.tryParse(json['id']?.toString() ?? ''),
      itemId: int.tryParse(json['item_id']?.toString() ?? ''),
      quantity: json['quantity']?.toString() ?? '',
      issuePartyId: int.tryParse(json['party_id']?.toString() ?? ''),
      saleId: int.tryParse(json['sale_id']?.toString() ?? ''),
    );
  }

  // Flock JSON
  factory FeedIssueEditModel.fromFlockJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};
    final region = farmer['region'] ?? {};
    final branch = farmer['branch'] ?? {};
    final cluster = farmer['cluster'] ?? {};

    return FeedIssueEditModel(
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
