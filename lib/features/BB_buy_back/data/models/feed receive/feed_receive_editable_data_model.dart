import 'package:armanhatcheryltd/features/BB_buy_back/data/models/feed%20receive/feee_receive_master_batch_list_model.dart';

class FeedReceiveEditModel {
  int? id;
  int? clusterId;
  int? itemId;
  int? saleId;
  int? status;

  // Master Info
  int? masterId;
  String? masterBatchNo;
  String? masterFarmerName;

  int? groupId;
  int? brandId;

  String? saleDate;
  String? remarks;
  String? quantity;

  String? itemName;
  String? itemCode;
  String? groupName;
  String? brandName;

  List<FeedReceiveEditModel> receiveItems;
  List<FeedReceiveEditModel> items;
  List<CreateMasterBatchListModel> masterBatches;

  FeedReceiveEditModel({
    this.id,
    this.clusterId,
    this.itemId,
    this.saleId,
    this.status,
    this.masterId,
    this.masterBatchNo,
    this.masterFarmerName,
    this.groupId,
    this.brandId,
    this.saleDate,
    this.remarks,
    this.quantity,
    this.itemName,
    this.itemCode,
    this.groupName,
    this.brandName,
    this.receiveItems = const [],
    this.items = const [],
    this.masterBatches = const [],
  });

  // Main JSON
  factory FeedReceiveEditModel.fromJson(Map<String, dynamic> json) {
    final receive = json['feed_receive'] ?? {};
    final masterBatch = json['editable_master_dropdown'] ?? {};
    final dropdowns = json['dropdowns'] ?? {};

    return FeedReceiveEditModel(
      id: int.tryParse(receive['id']?.toString() ?? ''),
      clusterId: int.tryParse(receive['cluster_id']?.toString() ?? ''),

      masterId: int.tryParse(masterBatch['id']?.toString() ?? ''),
      masterBatchNo: masterBatch['batch_no']?.toString() ?? '',
      masterFarmerName: masterBatch['farmer_name']?.toString() ?? '',

      saleDate: receive['sale_date']?.toString() ?? '',
      remarks: receive['remarks']?.toString() ?? '',
      status: int.tryParse(receive['status']?.toString() ?? ''),

      // Existing Receive Items
      receiveItems: (json['feed_receive_items'] as List? ?? [])
          .map(
            (e) => FeedReceiveEditModel.fromReceiveItemJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),

      // Master Batch Dropdown
      masterBatches: (dropdowns['masterBatches'] as List? ?? [])
          .map(
            (e) => CreateMasterBatchListModel.fromJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),

      // Items Dropdown
      items: (dropdowns['items'] as List? ?? [])
          .map(
            (e) =>
                FeedReceiveEditModel.fromItemJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
    );
  }

  // Receive Item JSON
  factory FeedReceiveEditModel.fromReceiveItemJson(Map<String, dynamic> json) {
    return FeedReceiveEditModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      itemId: int.tryParse(json['item_id']?.toString() ?? ''),
      quantity: json['quantity']?.toString() ?? '',
      saleId: int.tryParse(json['sale_id']?.toString() ?? ''),
    );
  }

  // Item Dropdown JSON
  factory FeedReceiveEditModel.fromItemJson(Map<String, dynamic> json) {
    final group = json['group'] ?? {};
    final brand = json['brand'] ?? {};

    return FeedReceiveEditModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      // itemId: int.tryParse(json['id']?.toString() ?? ''),
      itemName: json['item_name']?.toString() ?? '',
      itemCode: json['item_code']?.toString() ?? '',
      groupId: int.tryParse(json['group_id']?.toString() ?? ''),
      groupName: group['group_name']?.toString() ?? '',
      brandId: int.tryParse(json['brand_id']?.toString() ?? ''),
      brandName: brand['brand_name']?.toString() ?? '',
    );
  }
}
