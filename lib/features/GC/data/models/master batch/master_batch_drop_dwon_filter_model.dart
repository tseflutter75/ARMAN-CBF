class MasterBatchDropdownFilterModel {
  int? masterBatchId;
  String? label;

  MasterBatchDropdownFilterModel({this.masterBatchId, this.label});

  factory MasterBatchDropdownFilterModel.fromJson(Map<String, dynamic> json) {
    return MasterBatchDropdownFilterModel(
      masterBatchId: json['master_batch_id'],
      label: json['label'],
    );
  }
}
