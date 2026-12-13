class MasterBatchSingleViewModel {
  int? id;
  int? farmId;
  int? cfStandardId;
  String? openDate;
  String? batchNo;
  int? noOfDoc;
  String? closeDate;
  int? isProcess;
  int? status;

  int? farmInfoId;
  String? farmerName;

  //
  int? docksID;
  String? docType;
  double? feedCost;
  double? docPrice;
  double? buyBackPrice;
  double? fromRate;
  double? toRate;
  double? farmerWillGet;

  double? fromProfit;
  double? toProfit;
  double? farmerProfitPer;

  MasterBatchSingleViewModel({
    this.id,
    this.farmId,
    this.openDate,
    this.batchNo,
    this.noOfDoc,
    this.closeDate,
    this.isProcess,
    this.status,
    this.cfStandardId,

    this.farmInfoId,
    this.farmerName,

    this.docksID,
    this.docType,
    this.feedCost,
    this.docPrice,
    this.buyBackPrice,
    this.fromRate,
    this.toRate,
    this.farmerWillGet,
    this.fromProfit,
    this.toProfit,
    this.farmerProfitPer,
  });

  factory MasterBatchSingleViewModel.fromJson(Map<String, dynamic> json) {
    final farmInfo = json['farm_info'] ?? {};
    final doctype = json['standard'] ?? {};

    return MasterBatchSingleViewModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      openDate: json['open_date']?.toString(),
      batchNo: json['batch_no']?.toString(),
      noOfDoc: int.tryParse(json['no_of_doc']?.toString() ?? ''),
      closeDate: json['close_date']?.toString(),
      isProcess: int.tryParse(json['is_process']?.toString() ?? ''),
      status: int.tryParse(json['status']?.toString() ?? ''),

      farmInfoId: int.tryParse(farmInfo['id']?.toString() ?? ''),
      farmerName: farmInfo['farmer_name']?.toString(),

      docksID: int.tryParse(doctype['id']?.toString() ?? ''),
      docType: doctype['doc_type']?.toString(),
      feedCost: double.tryParse(doctype['feed_cost'].toString()),
      docPrice: double.tryParse(doctype['doc_price'].toString()),
      buyBackPrice: double.tryParse(doctype['buy_back_price'].toString()),
      fromRate: double.tryParse(doctype['from_rate'].toString()),
      toRate: double.tryParse(doctype['to_rate'].toString()),
      farmerWillGet: double.tryParse(doctype['farmer_will_get'].toString()),
      fromProfit: double.tryParse(doctype['from_profit'].toString()),
      toProfit: double.tryParse(doctype['to_profit'].toString()),
      farmerProfitPer: double.tryParse(doctype['farmer_profit_per'].toString()),
    );
  }
}
