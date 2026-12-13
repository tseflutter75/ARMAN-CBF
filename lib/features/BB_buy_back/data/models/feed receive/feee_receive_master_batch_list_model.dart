class CreateMasterBatchListModel {
  int? id;
  String? batchNo;
  String? farmerName;

  CreateMasterBatchListModel({this.id, this.batchNo, this.farmerName});

  factory CreateMasterBatchListModel.fromJson(Map<String, dynamic> json) {
    return CreateMasterBatchListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      batchNo: json['batch_no']?.toString() ?? '',
      farmerName: json['farmer_name']?.toString() ?? '',
    );
  }
}
