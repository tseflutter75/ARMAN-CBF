class FeedIssueListModel {
  int? id;
  int? partyId;
  int? branchId;
  String? saleDate;
  String? memoNo;
  int? status;
  String? issueItemsSumQuantity;
  int? flockId;
  String? flockNo;
  String? farmerName;
  String? farmerCode;

  FeedIssueListModel({
    this.id,
    this.partyId,
    this.branchId,
    this.saleDate,
    this.memoNo,
    this.status,
    this.issueItemsSumQuantity,
    this.flockId,
    this.flockNo,
    this.farmerName,
    this.farmerCode,
  });

  factory FeedIssueListModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? "";
    return FeedIssueListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      partyId: int.tryParse(json['party_id']?.toString() ?? ''),
      branchId: int.tryParse(json['branch_id']?.toString() ?? ''),
      saleDate: json['sale_date']?.toString() ?? '',
      memoNo: json['memo_no']?.toString() ?? '',
      status: int.tryParse(json['status']?.toString() ?? ''),
      issueItemsSumQuantity: json['issue_items_sum_quantity']?.toString() ?? '',
      flockId: flock['id'] ?? 0,
      flockNo: flock['flock_no'] ?? "",
      farmerCode: flock['farmer']['farmer_code'] ?? "",
      farmerName: flock['farmer']['farm_info']['farmer_name'] ?? "",
    );
  }
}
