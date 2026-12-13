class SalesCollectionDropDwonModel {
  int? id;
  int? farmId;
  String? flockNo;
  String? farmerName;

  SalesCollectionDropDwonModel({
    this.id,

    this.flockNo,

    this.farmId,
    this.farmerName,
  });

  factory SalesCollectionDropDwonModel.fromJson(Map<String, dynamic> json) {
    final farmInfo = json['farm_info'] ?? {};

    return SalesCollectionDropDwonModel(
      id: int.tryParse('${json['id']}'),
      farmId: int.tryParse('${json['farm_id']}'),
      flockNo: json['batch_no']?.toString(),
      farmerName: farmInfo['farmer_name']?.toString(),
    );
  }
}
