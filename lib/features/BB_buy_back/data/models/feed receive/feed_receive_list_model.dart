class FeedReceiveListModel {
  int? id;
  int? clusterId;
  int? branchId;
  int? regionId;
  int? status;

  String? saleDate;
  String? memoNo;
  String? issueItemsSumQuantity;
  String? clusterName;
  String? regionName;
  String? branchName;

  FeedReceiveListModel({
    this.id,
    this.clusterId,
    this.branchId,
    this.regionId,
    this.status,
    this.saleDate,
    this.memoNo,
    this.issueItemsSumQuantity,
    this.clusterName,
    this.regionName,
    this.branchName,
  });

  factory FeedReceiveListModel.fromJson(Map<String, dynamic> json) {
    return FeedReceiveListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      clusterId: int.tryParse(json['cluster_id']?.toString() ?? ''),
      branchId: int.tryParse(json['branch_id']?.toString() ?? ''),
      regionId: int.tryParse(json['region_id']?.toString() ?? ''),
      status: int.tryParse(json['status']?.toString() ?? ''),

      saleDate: json['sale_date']?.toString() ?? '',
      memoNo: json['memo_no']?.toString() ?? '',
      issueItemsSumQuantity: json['issue_items_sum_quantity']?.toString() ?? '',

      clusterName: json['cluster']?['cluster_name']?.toString() ?? '',
      regionName: json['region']?['region_name']?.toString() ?? '',
      branchName: json['branch']?['branch_name']?.toString() ?? '',
    );
  }
}
