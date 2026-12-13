class MasterBatchEditModel {
  // all ids
  int? id;
  int? farmId;
  int? cfStandardId;

  // normal data
  String? batchNo;
  int? noOfDoc;
  String? openDate;
  String? closeDate;
  int? status;

  // farms
  int? farmsId;
  String? farmerName;

  // docs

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

  MasterBatchEditModel({
    this.id,
    this.farmId,
    this.batchNo,
    this.noOfDoc,
    this.openDate,
    this.closeDate,
    this.status,
    this.farmsId,
    this.farmerName,
    this.cfStandardId,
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

  factory MasterBatchEditModel.fromJson(Map<String, dynamic> json) {
    return MasterBatchEditModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmId: int.tryParse(json['farm_id']?.toString() ?? ''),
      cfStandardId: int.tryParse(json['cf_standard_id'].toString()),
      batchNo: json['batch_no']?.toString(),
      noOfDoc: int.tryParse(json['no_of_doc']?.toString() ?? ''),
      openDate: json['open_date']?.toString(),
      closeDate: json['close_date']?.toString(),
      status: int.tryParse(json['status']?.toString() ?? ''),

      // farms
      farmsId: int.tryParse(json['id']?.toString() ?? ''),
      farmerName: json['farmer_name']?.toString(),

      /// docs
      docksID: int.tryParse(json['id']?.toString() ?? ''),
      docType: json['doc_type']?.toString(),
      feedCost: double.tryParse(json['feed_cost'].toString()),
      docPrice: double.tryParse(json['doc_price'].toString()),
      buyBackPrice: double.tryParse(json['buy_back_price'].toString()),
      fromRate: double.tryParse(json['from_rate'].toString()),
      toRate: double.tryParse(json['to_rate'].toString()),
      farmerWillGet: double.tryParse(json['farmer_will_get'].toString()),
      fromProfit: double.tryParse(json['from_profit'].toString()),
      toProfit: double.tryParse(json['to_profit'].toString()),
      farmerProfitPer: double.tryParse(json['farmer_profit_per'].toString()),
    );
  }
}
