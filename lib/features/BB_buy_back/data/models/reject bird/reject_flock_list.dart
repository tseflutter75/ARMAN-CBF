class RejectFlockListModel {
  final int? flockId;
  final String? flockNo;

  final int? farmerId;
  final int? farmId;
  final String? farmerCode;
  final String? farmerName;

  RejectFlockListModel({
    this.flockId,
    this.flockNo,
    this.farmerId,
    this.farmId,
    this.farmerName,
    this.farmerCode,
  });

  factory RejectFlockListModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return RejectFlockListModel(
      flockId: json['id'] ?? 0,
      flockNo: json['flock_no'] ?? "",

      farmerId: farmer['id'] ?? 0,
      farmId: farmer['farm_id'] ?? 0,
      farmerCode: farmer['farmer_code'] ?? "",
      farmerName: farmInfo['farmer_name'] ?? "",
    );
  }
}
