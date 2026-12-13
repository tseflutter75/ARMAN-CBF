class FeedReceiveItemModel {
  int? id;
  String? itemName;
  String? itemCode;
  int? groupId;
  int? brandId;

  String? groupName;
  String? brandName;

  FeedReceiveItemModel({
    this.id,
    this.itemName,
    this.itemCode,
    this.groupId,
    this.brandId,
    this.groupName,
    this.brandName,
  });

  factory FeedReceiveItemModel.fromJson(Map<String, dynamic> json) {
    final group = json['group'] ?? {};
    final brand = json['brand'] ?? {};

    return FeedReceiveItemModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      itemName: json['item_name']?.toString() ?? '',
      itemCode: json['item_code']?.toString() ?? '',
      groupId: int.tryParse(json['group_id']?.toString() ?? ''),
      brandId: int.tryParse(json['brand_id']?.toString() ?? ''),
      groupName: group['group_name']?.toString() ?? '',
      brandName: brand['brand_name']?.toString() ?? '',
    );
  }
}
