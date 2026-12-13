class MasterBatchCreateModel {
  int? id;
  String? farmerName;
  int? agreementID;
  String? doctype;

  MasterBatchCreateModel({
    this.id,
    this.farmerName,
    this.agreementID,
    this.doctype,
  });

  factory MasterBatchCreateModel.fromJson(Map<String, dynamic> json) {
    return MasterBatchCreateModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmerName: json['farmer_name']?.toString() ?? '',
      agreementID: json['id'] ?? 0,
      doctype: json['doc_type'] ?? "",
    );
  }
}
