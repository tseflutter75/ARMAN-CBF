class BatchEditableModel {
  int? id;
  int? companyId;
  int? masterBatchId;
  int? farmerId;
  int? cfStandardId;

  String? flockOpenDate;
  String? flockCloseDate;
  String? flockNo;

  int? totalDocNo;
  int? liveDocNo;
  int? docWeight;

  double? docPrice;
  double? feedActualCost;
  double? docActualCost;

  double? fcrFrom1;
  double? fcrTo1;
  double? fcrBonus1;

  double? fcrFrom2;
  double? fcrTo2;
  double? fcrBonus2;

  double? feedPrice;
  double? administratorCost;
  double? targetProductionCost;
  double? targetCostBonus;

  double? minGrowingCharge;
  double? maxGrowingCharge;

  double? salesRate;
  double? salesRateBonus;
  double? shortBirdPenalty;

  double? serviceCharge;
  double? medicineCost;
  double? feedCost;

  double? growingCharge;
  double? minimumGrowingCharge;
  double? incentiveIncrease;
  double? incentiveDecrease;

  String? subsidyDate;
  double? subsidyAmount;
  double? farmMigrationCost;

  String? remarks;

  int? isFlockClosed;
  int? isBillProcessed;

  String? billProcessDate;

  double? buyBackPrice;
  double? fromRate;
  double? toRate;
  double? farmerWillGet;
  double? fromProfit;
  double? toProfit;
  double? farmerProfitPer;

  String? docBreedName;
  int? docBreedId;
  int? hatcheryId;

  String? receivedDate;
  String? startingDocQty;
  String? boxMortality;
  String? docCondition;

  int? status;

  int? docTypeConditionId;
  String? docConditionFarmType;

  BatchEditableModel({
    this.id,
    this.companyId,
    this.masterBatchId,
    this.farmerId,
    this.cfStandardId,
    this.flockOpenDate,
    this.flockNo,
    this.totalDocNo,
    this.liveDocNo,
    this.docWeight,
    this.docPrice,
    this.feedActualCost,
    this.docActualCost,
    this.fcrFrom1,
    this.fcrTo1,
    this.fcrBonus1,
    this.fcrFrom2,
    this.fcrTo2,
    this.fcrBonus2,
    this.feedPrice,
    this.administratorCost,
    this.targetProductionCost,
    this.targetCostBonus,
    this.minGrowingCharge,
    this.maxGrowingCharge,
    this.salesRate,
    this.salesRateBonus,
    this.shortBirdPenalty,
    this.serviceCharge,
    this.medicineCost,
    this.feedCost,
    this.growingCharge,
    this.minimumGrowingCharge,
    this.incentiveIncrease,
    this.incentiveDecrease,
    this.subsidyDate,
    this.subsidyAmount,
    this.farmMigrationCost,
    this.remarks,
    this.isFlockClosed,
    this.isBillProcessed,
    this.flockCloseDate,
    this.billProcessDate,
    this.buyBackPrice,
    this.fromRate,
    this.toRate,
    this.farmerWillGet,
    this.fromProfit,
    this.toProfit,
    this.farmerProfitPer,
    this.docBreedName,
    this.docBreedId,
    this.hatcheryId,
    this.receivedDate,
    this.startingDocQty,
    this.boxMortality,
    this.docCondition,
    this.status,
    this.docTypeConditionId,
    this.docConditionFarmType,
  });

  factory BatchEditableModel.fromJson(Map<String, dynamic> json) {
    final docTYPE = json['doc'] ?? {};
    return BatchEditableModel(
      id: int.tryParse(json['id'].toString()),
      companyId: int.tryParse(json['company_id'].toString()),
      masterBatchId: int.tryParse(json['master_batch_id'].toString()),
      farmerId: int.tryParse(json['farmer_id'].toString()),
      cfStandardId: int.tryParse(json['cf_standard_id'].toString()),

      flockOpenDate: json['flock_open_date'] ?? '',
      flockNo: json['flock_no'] ?? '',

      totalDocNo: int.tryParse(json['total_doc_no'].toString()),
      liveDocNo: int.tryParse(json['live_doc_no'].toString()),
      docWeight: int.tryParse(json['doc_weight'].toString()),

      docPrice: double.tryParse(json['doc_price'].toString()),
      feedActualCost: double.tryParse(json['feed_actual_cost'].toString()),
      docActualCost: double.tryParse(json['doc_actual_cost'].toString()),

      fcrFrom1: double.tryParse(json['fcr_from1'].toString()),
      fcrTo1: double.tryParse(json['fcr_to1'].toString()),
      fcrBonus1: double.tryParse(json['fcr_bonus1'].toString()),

      fcrFrom2: double.tryParse(json['fcr_from2'].toString()),
      fcrTo2: double.tryParse(json['fcr_to2'].toString()),
      fcrBonus2: double.tryParse(json['fcr_bonus2'].toString()),

      feedPrice: double.tryParse(json['feed_price'].toString()),
      administratorCost: double.tryParse(json['administrator_cost'].toString()),
      targetProductionCost: double.tryParse(
        json['target_production_cost'].toString(),
      ),
      targetCostBonus: double.tryParse(json['target_cost_bonus'].toString()),

      minGrowingCharge: double.tryParse(json['min_growing_charge'].toString()),
      maxGrowingCharge: double.tryParse(json['max_growing_charge'].toString()),

      salesRate: double.tryParse(json['sales_rate'].toString()),
      salesRateBonus: double.tryParse(json['sales_rate_bonus'].toString()),
      shortBirdPenalty: double.tryParse(json['short_bird_penalty'].toString()),

      serviceCharge: double.tryParse(json['service_charge'].toString()),
      medicineCost: double.tryParse(json['medicine_cost'].toString()),
      feedCost: double.tryParse(json['feed_cost'].toString()),

      growingCharge: double.tryParse(json['growing_charge'].toString()),
      minimumGrowingCharge: double.tryParse(
        json['minimum_growing_charge'].toString(),
      ),
      incentiveIncrease: double.tryParse(json['incentive_increase'].toString()),
      incentiveDecrease: double.tryParse(json['incentive_decrease'].toString()),

      subsidyDate: json['subsidy_date'] ?? '',
      subsidyAmount: double.tryParse(json['subsidy_amount'].toString()),
      farmMigrationCost: double.tryParse(
        json['farm_migration_cost'].toString(),
      ),

      remarks: json['remarks'] ?? '',

      isFlockClosed: int.tryParse(json['is_flock_closed'].toString()),
      isBillProcessed: int.tryParse(json['is_bill_processed'].toString()),

      flockCloseDate: json['flock_close_date'] ?? '',
      billProcessDate: json['bill_process_date'] ?? '',

      buyBackPrice: double.tryParse(json['buy_back_price'].toString()),
      fromRate: double.tryParse(json['from_rate'].toString()),
      toRate: double.tryParse(json['to_rate'].toString()),
      farmerWillGet: double.tryParse(json['farmer_will_get'].toString()),
      fromProfit: double.tryParse(json['from_profit'].toString()),
      toProfit: double.tryParse(json['to_profit'].toString()),
      farmerProfitPer: double.tryParse(json['farmer_profit_per'].toString()),

      docBreedName: json['doc_breed_name'] ?? '',
      docBreedId: int.tryParse(json['doc_breed_id'].toString()),
      hatcheryId: int.tryParse(json['hatchery_id'].toString()),

      receivedDate: json['received_date'] ?? '',
      startingDocQty: json['starting_doc_qty']?.toString() ?? '',
      boxMortality: json['box_mortality']?.toString() ?? '',
      docCondition: json['doc_condition'] ?? '',

      status: int.tryParse(json['status'].toString()),

      docTypeConditionId: int.tryParse(docTYPE['id'].toString()),
      docConditionFarmType: docTYPE['farm_type'] ?? '',
    );
  }
}

class BatchInfoEditListModel {
  int? id;
  int? farmID;
  String? batchNo;
  String? farmerName;

  int? agreementID;
  String? doctype;

  int? famrsIDD;
  String? farmerCode;

  int? breedsId;
  String? breedName;

  int? hatcheriesId;
  String? hatcheriesName;

  BatchInfoEditListModel({
    this.id,
    this.farmID,
    this.batchNo,
    this.farmerName,
    this.agreementID,
    this.famrsIDD,
    this.farmerCode,
    this.doctype,
    this.breedsId,
    this.breedName,
    this.hatcheriesId,
    this.hatcheriesName,
  });

  factory BatchInfoEditListModel.fromJson(Map<String, dynamic> json) {
    final farmInfo = json['farm_info'] ?? {};

    return BatchInfoEditListModel(
      // Master batch
      id: int.tryParse(json['id'].toString()),
      farmID: int.tryParse(json['farm_id'].toString()),
      batchNo: json['batch_no'] ?? '',
      farmerName: farmInfo['farmer_name'] ?? '',

      // Agreement
      agreementID: int.tryParse(json['id'].toString()),
      doctype: json['doc_type'] ?? '',

      // farms
      famrsIDD: int.tryParse(json['id'].toString()),
      farmerCode: json['farmer_code'] ?? '',

      // Breed
      breedsId: int.tryParse(json['id'].toString()),
      breedName: json['lookup_value'] ?? '',

      // Hatchery
      hatcheriesId: int.tryParse(json['id'].toString()),
      hatcheriesName: json['brand_name'] ?? '',
    );
  }
}
