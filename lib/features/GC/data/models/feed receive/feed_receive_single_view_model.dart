class FeedReceiveSingleViewModel {
  int? id;
  int? status;
  String? memoNo;
  String? cluster;
  String? masterBatchNo;
  String? masterBatchName;
  String? branch;
  String? region;
  String? saleDate;
  String? remarks;

  List<FeedReceiveItemModel> items;

  FeedReceiveSingleViewModel({
    this.id,
    this.status,
    this.memoNo,
    this.cluster,
    this.masterBatchNo,
    this.masterBatchName,
    this.branch,
    this.region,
    this.saleDate,
    this.remarks,
    this.items = const [],
  });

  factory FeedReceiveSingleViewModel.fromJson(Map<String, dynamic> json) {
    return FeedReceiveSingleViewModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      status: int.tryParse(json['status']?.toString() ?? ''),
      memoNo: json['memo_no']?.toString() ?? '',
      cluster: json['cluster']?.toString() ?? '',
      masterBatchNo: json['master_batch']?.toString() ?? '',
      masterBatchName: json['farm_name']?.toString() ?? '',

      branch: json['branch']?.toString() ?? '',
      region: json['region']?.toString() ?? '',
      saleDate: json['sale_date']?.toString() ?? '',
      remarks: json['remarks']?.toString() ?? '',

      items: (json['items'] as List? ?? [])
          .map(
            (e) => FeedReceiveItemModel.fromJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
    );
  }
}

class FeedReceiveItemModel {
  int? id;
  String? itemName;
  String? itemCode;
  String? groupName;
  String? brandName;
  String? quantity;

  FeedReceiveItemModel({
    this.id,
    this.itemName,
    this.itemCode,
    this.groupName,
    this.brandName,
    this.quantity,
  });

  factory FeedReceiveItemModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] ?? {};
    final group = item['group'] ?? {};
    final brand = item['brand'] ?? {};

    return FeedReceiveItemModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      itemName: item['item_name']?.toString() ?? '',
      itemCode: item['item_code']?.toString() ?? '',
      groupName: group['group_name']?.toString() ?? '',
      brandName: brand['brand_name']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
    );
  }
}
