class DocTypeConditionModel {
  int? id;
  int? companyId;
  String? farmType;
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

  int? status;

  DocTypeConditionModel({
    this.id,
    this.companyId,
    this.farmType,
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
    this.status,
  });

  DocTypeConditionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    farmType = json['farm_type'];
    docType = json['doc_type'];

    feedCost = double.tryParse(json['feed_cost']?.toString() ?? '');
    docPrice = double.tryParse(json['doc_price']?.toString() ?? '');

    buyBackPrice = double.tryParse(json['buy_back_price']?.toString() ?? '');
    fromRate = double.tryParse(json['from_rate']?.toString() ?? '');
    toRate = double.tryParse(json['to_rate']?.toString() ?? '');
    farmerWillGet = double.tryParse(json['farmer_will_get']?.toString() ?? '');

    fromProfit = double.tryParse(json['from_profit']?.toString() ?? '');
    toProfit = double.tryParse(json['to_profit']?.toString() ?? '');
    farmerProfitPer = double.tryParse(
      json['farmer_profit_per']?.toString() ?? '',
    );

    status = int.tryParse(json['status']?.toString() ?? '');
  }
}
