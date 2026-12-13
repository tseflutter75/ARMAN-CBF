class ShedFilterListModel {
  int? farmId;
  String? dealerName;

  ShedFilterListModel({this.farmId, this.dealerName});

  factory ShedFilterListModel.fromJson(Map<String, dynamic> json) {
    return ShedFilterListModel(
      farmId: json['farm_id'],
      dealerName: json['dealer_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'farm_id': farmId, 'dealer_name': dealerName};
  }
}
