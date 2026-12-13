class DailyFlockSalesCreateModel {
  final int? flockId;
  final String? flockNo;

  final int? farmerId;
  final int? farmId;
  final String? farmerCode;
  final String? farmerName;

  // bird condition
  final int? birdConditionId;
  final String? lookupValue;

  // customer
  final int? customerId;
  final String? customerName;
  final String? mobileNo;

  DailyFlockSalesCreateModel({
    this.flockId,
    this.flockNo,
    this.farmerId,
    this.farmId,
    this.farmerName,
    this.farmerCode,
    this.birdConditionId,
    this.lookupValue,
    this.customerId,
    this.customerName,
    this.mobileNo,
  });

  factory DailyFlockSalesCreateModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return DailyFlockSalesCreateModel(
      flockId: json['id'] ?? 0,
      flockNo: json['flock_no'] ?? "",

      farmerId: farmer['id'] ?? 0,
      farmId: farmer['farm_id'] ?? 0,
      farmerCode: farmer['farmer_code'] ?? "",
      farmerName: farmInfo['farmer_name'] ?? "",

      birdConditionId: json['id'] ?? 0,
      lookupValue: json['lookup_value'] ?? "",

      customerId: json['id'] ?? 0,
      customerName: json['party_name'] ?? "",
      mobileNo: json['mobile_no'] ?? "",
    );
  }
}
