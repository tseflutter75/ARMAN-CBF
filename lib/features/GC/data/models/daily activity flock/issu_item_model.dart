class FeedItemModel {
  final int? id;
  final int? itemId;
  final String? itemName;
  final String? itemCode;

  FeedItemModel({this.id, this.itemId, this.itemName, this.itemCode});

  factory FeedItemModel.fromJson(Map<String, dynamic> json) {
    return FeedItemModel(
      id: json['id'],
      itemId: json['item_id'],
      itemName: json['item_name'],
      itemCode: json['item_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_id': itemId,
      'item_name': itemName,
      'item_code': itemCode,
    };
  }
}
