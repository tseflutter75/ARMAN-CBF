class RejectBirdListModel {
  int? id;
  int? flockId;
  int? shedId;
  int? farmId;
  int? type;
  int? qty;

  String? reason;

  String? flockNo;
  String? farmerCode;
  String? farmerName;

  RejectBirdListModel({
    this.id,
    this.flockId,
    this.shedId,
    this.farmId,
    this.type,
    this.qty,
    this.reason,
    this.flockNo,
    this.farmerCode,
    this.farmerName,
  });

  factory RejectBirdListModel.fromJson(Map<String, dynamic> json) {
    final flocks = json['flocks'] ?? {};
    final shedInfo = json['shed_info'] ?? {};
    final farmInfo = json['farm_info'] ?? {};

    return RejectBirdListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      flockId: int.tryParse(json['flock_id']?.toString() ?? ''),
      shedId: int.tryParse(json['shed_id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      type: int.tryParse(json['type']?.toString() ?? ''),
      qty: int.tryParse(json['qty']?.toString() ?? ''),

      reason: json['reason']?.toString() ?? '',

      flockNo: flocks['flock_no']?.toString() ?? '',
      farmerCode: shedInfo['farmer_code']?.toString() ?? '',
      farmerName: farmInfo['farmer_name']?.toString() ?? '',
    );
  }
}
