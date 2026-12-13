class MasterBatchListModel {
  int? id;
  int? farmId;
  String? batchNo;
  int? noOfDoc;
  String? openDate;
  int? status;
  int? farmInfoId;
  String? farmerName;

  MasterBatchListModel({
    this.id,
    this.farmId,
    this.batchNo,
    this.noOfDoc,
    this.openDate,
    this.status,
    this.farmInfoId,
    this.farmerName,
  });

  factory MasterBatchListModel.fromJson(Map<String, dynamic> json) {
    final farmInfo = json['farm_info'] ?? {};
    return MasterBatchListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      batchNo: json['batch_no']?.toString(),
      noOfDoc: int.tryParse(json['no_of_doc']?.toString() ?? ''),
      openDate: json['open_date']?.toString(),
      status: int.tryParse(json['status']?.toString() ?? ''),
      farmInfoId: int.tryParse(farmInfo['id']?.toString() ?? ''),
      farmerName: farmInfo['farmer_name']?.toString(),
    );
  }
}
