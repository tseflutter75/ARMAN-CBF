class BatchDropdownFilterModel {
  int? masterBatchId;
  String? label;

  BatchDropdownFilterModel({this.masterBatchId, this.label});

  factory BatchDropdownFilterModel.fromJson(Map<String, dynamic> json) {
    return BatchDropdownFilterModel(
      masterBatchId: json['master_batch_id'],
      label: json['label'],
    );
  }
}
