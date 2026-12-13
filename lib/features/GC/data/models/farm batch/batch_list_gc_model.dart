class BatchListGcModel {
  int? id;
  int? farmerId;
  String? flockNo;
  String? flockOpenDate;
  int? cfStandardId;
  String? startingDocQty;
  String? boxMortality;
  int? totalDocNo;
  int? status;

  String? farmerCode;
  String? farmerName;
  String? docType;

  BatchListGcModel({
    this.id,
    this.farmerId,
    this.flockNo,
    this.flockOpenDate,
    this.cfStandardId,
    this.startingDocQty,
    this.boxMortality,
    this.totalDocNo,
    this.status,
    this.farmerCode,
    this.farmerName,
    this.docType,
  });

  factory BatchListGcModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};
    final doc = json['doc'] ?? {};

    return BatchListGcModel(
      id: json['id'],
      farmerId: json['farmer_id'],
      flockNo: json['flock_no']?.toString() ?? "",
      flockOpenDate: json['flock_open_date']?.toString() ?? "",
      cfStandardId: json['cf_standard_id'],
      startingDocQty: json['starting_doc_qty']?.toString() ?? "",
      boxMortality: json['box_mortality']?.toString() ?? "",
      totalDocNo: json['total_doc_no'],
      status: json['status'],

      farmerCode: farmer['farmer_code']?.toString() ?? "",
      farmerName: farmInfo['farmer_name']?.toString() ?? "",
      docType: doc['doc_type']?.toString() ?? "",
    );
  }
}
