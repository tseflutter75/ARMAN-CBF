class CreateMasterBatchListModel {
  int? id;
  String? farmerCode;
  int? farmId;
  String? farmerName;

  CreateMasterBatchListModel({
    this.id,
    this.farmerCode,
    this.farmId,
    this.farmerName,
  });

  factory CreateMasterBatchListModel.fromJson(Map<String, dynamic> json) {
    return CreateMasterBatchListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmerCode: json['farmer_code']?.toString() ?? '',
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      farmerName: json['farm_info']?['farmer_name']?.toString() ?? '',
    );
  }
}
