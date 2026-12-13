class BatchListModel {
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

  BatchListModel({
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

  factory BatchListModel.fromJson(Map<String, dynamic> json) {
    final dealer = json['master_batch'] ?? {};
    final farmInfo = dealer['farm_info'] ?? {};
    final farmer = json['farmer'] ?? {};
    final doc = json['doc'] ?? {};

    return BatchListModel(
      id: json['id'] ?? 0,
      farmerId: json['farmer_id'] ?? 0,
      flockNo: json['flock_no']?.toString() ?? "",
      flockOpenDate: json['flock_open_date'] ?? "",
      cfStandardId: json['cf_standard_id'] ?? 0,
      startingDocQty: json['starting_doc_qty']?.toString() ?? "",
      boxMortality: json['box_mortality']?.toString() ?? "",
      totalDocNo: json['total_doc_no'] ?? 0,
      status: json['status'] ?? 0,

      farmerCode: farmer['farmer_code'] ?? "",
      farmerName: farmInfo['farmer_name'] ?? "",
      docType: doc['doc_type'] ?? "",
    );
  }
}
