class CauseOfDeadListModel {
  final int? id;
  final String? lookupValue;
  final String? lookupCode;
  final int? lookupTypeId;
  final int? companyId;
  final int? slNo;

  CauseOfDeadListModel({
    this.id,
    this.lookupValue,
    this.lookupCode,
    this.lookupTypeId,
    this.companyId,
    this.slNo,
  });

  factory CauseOfDeadListModel.fromJson(Map<String, dynamic> json) {
    return CauseOfDeadListModel(
      id: json['id'],
      lookupValue: json['lookup_value'],
      lookupCode: json['lookup_code'],
      lookupTypeId: json['lookup_type_id'],
      companyId: json['company_id'],
      slNo: json['sl_no'],
    );
  }
}
