class FeedIssueItemListModel {
  int? id;
  int? itemId;
  String? itemCode;
  String? itemName;
  int? maxUnitRate;

  int? groupId;
  int? brandId;

  String? groupName;
  String? brandName;

  FeedIssueItemListModel({
    this.id,
    this.itemId,
    this.itemCode,
    this.itemName,
    this.maxUnitRate,
    this.groupId,
    this.brandId,
    this.groupName,
    this.brandName,
  });

  factory FeedIssueItemListModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] ?? {};
    final group = item['group'] ?? {};
    final brand = item['brand'] ?? {};

    return FeedIssueItemListModel(
      id: int.tryParse(json['item_id']?.toString() ?? '0'),

      itemId: int.tryParse(item['id']?.toString() ?? '0'),
      itemCode: item['item_code']?.toString() ?? '',
      itemName: item['item_name']?.toString() ?? '',
      maxUnitRate: int.tryParse(item['max_unit_rate']?.toString() ?? '0'),

      groupId: int.tryParse(group['group_id']?.toString() ?? '0'),
      brandId: int.tryParse(brand['brand_id']?.toString() ?? '0'),

      // Group Information
      groupName: group['group_name']?.toString() ?? '',

      // Brand Information
      brandName: brand['brand_name']?.toString() ?? '',
    );
  }
}
