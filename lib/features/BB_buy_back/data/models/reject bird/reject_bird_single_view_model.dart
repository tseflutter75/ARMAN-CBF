class RejectBirdSingleViewModel {
  int? id;
  int? companyId;
  int? flockId;
  int? shedId;
  int? farmId;
  int? type;
  int? qty;
  int? createdBy;
  int? updatedBy;
  int? status;

  String? reason;
  String? createdAt;
  String? updatedAt;

  String? flockNo;
  String? farmerCode;
  String? farmerName;

  RejectBirdSingleViewModel({
    this.id,
    this.companyId,
    this.flockId,
    this.shedId,
    this.farmId,
    this.type,
    this.qty,
    this.createdBy,
    this.updatedBy,
    this.status,
    this.reason,
    this.createdAt,
    this.updatedAt,
    this.flockNo,
    this.farmerCode,
    this.farmerName,
  });

  factory RejectBirdSingleViewModel.fromJson(Map<String, dynamic> json) {
    final flocks = json['flocks'] ?? {};
    final shedInfo = json['shed_info'] ?? {};
    final farmInfo = json['farm_info'] ?? {};

    return RejectBirdSingleViewModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      companyId: int.tryParse(json['company_id']?.toString() ?? ''),
      flockId: int.tryParse(json['flock_id']?.toString() ?? ''),
      shedId: int.tryParse(json['shed_id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      type: int.tryParse(json['type']?.toString() ?? ''),
      qty: int.tryParse(json['qty']?.toString() ?? ''),
      createdBy: int.tryParse(json['created_by']?.toString() ?? ''),
      updatedBy: int.tryParse(json['updated_by']?.toString() ?? ''),
      status: int.tryParse(json['status']?.toString() ?? ''),

      reason: json['reason']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',

      flockNo: flocks['flock_no']?.toString() ?? '',
      farmerCode: shedInfo['farmer_code']?.toString() ?? '',
      farmerName: farmInfo['farmer_name']?.toString() ?? '',
    );
  }
}
