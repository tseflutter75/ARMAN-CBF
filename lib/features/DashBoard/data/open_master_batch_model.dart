class OpenMasterBatchModel {
  int? id;
  int? farmId;
  String? batchNo;
  int? noOfDoc;
  String? openDate;
  int? status;
  String? farmerName;

  OpenMasterBatchModel({
    this.id,
    this.farmId,
    this.batchNo,
    this.noOfDoc,
    this.openDate,
    this.status,
    this.farmerName,
  });

  factory OpenMasterBatchModel.fromJson(Map<String, dynamic> json) {
    return OpenMasterBatchModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      batchNo: json['batch_no']?.toString() ?? '',
      noOfDoc: int.tryParse(json['no_of_doc']?.toString() ?? ''),
      openDate: json['open_date']?.toString() ?? '',
      status: int.tryParse(json['status']?.toString() ?? ''),
      farmerName: json['farm_info']?['farmer_name']?.toString() ?? '',
    );
  }
}
