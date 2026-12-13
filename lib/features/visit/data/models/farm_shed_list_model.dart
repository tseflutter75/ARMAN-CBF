class FarmShedListModel {
  final int? id;
  final int? farmId;
  final String? shedFarmerCode;
  final String? farmerName;
  final String? contractPerson;
  final String? contractMobile;

  FarmShedListModel({
    this.id,
    this.farmId,
    this.shedFarmerCode,
    this.farmerName,
    this.contractPerson,
    this.contractMobile,
  });

  factory FarmShedListModel.fromJson(Map<String, dynamic> json) {
    final farmInfo = json['farm_info'] ?? {};
    return FarmShedListModel(
      id: json['id'] ?? 0,
      farmId: json['farm_id'] ?? 0,
      shedFarmerCode: json['farmer_code'] ?? '',
      farmerName: farmInfo['farmer_name'] ?? '',
      contractMobile: farmInfo['f_mobile'] ?? '',
      contractPerson: farmInfo['f_name'] ?? '',
    );
  }
}
