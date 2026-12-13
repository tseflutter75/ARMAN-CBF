class BirdConditionListModel {
  final int? id;
  final String? lookupValue;
  final String? lookupCode;
  final int? lookupTypeId;
  final int? companyId;
  final int? slNo;

  BirdConditionListModel({
    this.id,
    this.lookupValue,
    this.lookupCode,
    this.lookupTypeId,
    this.companyId,
    this.slNo,
  });

  factory BirdConditionListModel.fromJson(Map<String, dynamic> json) {
    return BirdConditionListModel(
      id: json['id'] ?? 0,
      lookupValue: json['lookup_value'] ?? "",
      lookupCode: json['lookup_code'] ?? "",
      lookupTypeId: json['lookup_type_id'] ?? 0,
      companyId: json['company_id'] ?? 0,
      slNo: json['sl_no'] ?? 0,
    );
  }
}
