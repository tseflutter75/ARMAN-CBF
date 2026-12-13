class BatchInfoCreateGetFarmerModel {
  int? id;
  String? farmerCode;

  BatchInfoCreateGetFarmerModel({this.id, this.farmerCode});

  factory BatchInfoCreateGetFarmerModel.fromJson(Map<String, dynamic> json) {
    return BatchInfoCreateGetFarmerModel(
      id: json['id'] ?? 0,

      farmerCode: json['farmer_code'] ?? "",
    );
  }
}
