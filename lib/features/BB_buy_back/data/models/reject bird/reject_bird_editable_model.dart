class RejectBirdEditableModel {
  // json Data
  int? id;
  int? companyId;
  int? flockId;
  int? shedId;
  int? farmId;
  int? type;
  int? qty;
  int? status;

  String? reason;

  // Flock Dropdown
  int? flocksID;
  String? flockNo;
  int? farmerId;
  String? farmerCode;
  String? farmerName;

  List<RejectBirdEditableModel> flocks;

  RejectBirdEditableModel({
    this.id,
    this.companyId,
    this.flockId,
    this.shedId,
    this.farmId,
    this.type,
    this.qty,
    this.status,
    this.reason,
    this.flocksID,
    this.flockNo,
    this.farmerId,
    this.farmerCode,
    this.farmerName,
    this.flocks = const [],
  });

  factory RejectBirdEditableModel.fromJson(Map<String, dynamic> json) {
    return RejectBirdEditableModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      companyId: int.tryParse(json['company_id']?.toString() ?? ''),
      flockId: int.tryParse(json['flock_id']?.toString() ?? ''),
      shedId: int.tryParse(json['shed_id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      type: int.tryParse(json['type']?.toString() ?? ''),
      qty: int.tryParse(json['qty']?.toString() ?? ''),
      status: int.tryParse(json['status']?.toString() ?? ''),
      reason: json['reason']?.toString() ?? '',

      flocks: (json['flocks'] as List? ?? [])
          .map(
            (e) => RejectBirdEditableModel.fromFlockJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),
    );
  }

  factory RejectBirdEditableModel.fromFlockJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return RejectBirdEditableModel(
      flocksID: int.tryParse(json['id']?.toString() ?? ''),
      farmerId: int.tryParse(json['farmer_id']?.toString() ?? ''),
      flockNo: json['flock_no']?.toString() ?? '',
      farmId: int.tryParse(farmer['farm_id']?.toString() ?? ''),
      farmerCode: farmer['farmer_code']?.toString() ?? '',
      farmerName: farmInfo['farmer_name']?.toString() ?? '',
    );
  }
}
