// class FeedReturnItemModel {
//   int? id;
//   String? itemName;
//   String? itemCode;
//   int? groupId;
//   int? brandId;

//   String? groupName;
//   String? brandName;

//   FeedReturnItemModel({
//     this.id,
//     this.itemName,
//     this.itemCode,
//     this.groupId,
//     this.brandId,
//     this.groupName,
//     this.brandName,
//   });

//   factory FeedReturnItemModel.fromJson(Map<String, dynamic> json) {
//     final group = json['group'] ?? {};
//     final brand = json['brand'] ?? {};

//     return FeedReturnItemModel(
//       id: int.tryParse(json['id']?.toString() ?? ''),
//       itemName: json['item_name']?.toString() ?? '',
//       itemCode: json['item_code']?.toString() ?? '',
//       groupId: int.tryParse(json['group_id']?.toString() ?? ''),
//       brandId: int.tryParse(json['brand_id']?.toString() ?? ''),

//       // Group Information
//       groupName: group['group_name']?.toString() ?? '',

//       // Brand Information
//       brandName: brand['brand_name']?.toString() ?? '',
//     );
//   }
// }

class FeedReturnItemModel {
  int? id;
  int? itemId;
  String? itemCode;
  String? itemName;
  int? maxUnitRate;

  int? groupId;
  int? brandId;

  String? groupName;
  String? brandName;

  FeedReturnItemModel({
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

  factory FeedReturnItemModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] ?? {};
    final group = item['group'] ?? {};
    final brand = item['brand'] ?? {};

    return FeedReturnItemModel(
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
