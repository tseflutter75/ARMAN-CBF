class BatchSingleViewModel {
  int? id;
  int? companyId;
  int? masterBatchId;
  String? masterBatchNo;
  int? farmerId;
  int? cfStandardId;

  String? flockOpenDate;
  String? receivedDate;
  String? flockNo;

  int? docBreedId;
  int? hatcheryId;
  String? docBreedName;

  String? startingDocQty;
  String? boxMortality;
  int? totalDocNo;
  int? liveDocNo;
  int? docWeight;
  String? docCondition;
  String? remarks;
  int? status;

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

  int? isFlockClosed;
  int? isBillProcessed;

  String? flockCloseDate;
  String? billProcessDate;

  double? buyBackPrice;
  double? fromRate;
  double? toRate;
  double? farmerWillGet;
  double? fromProfit;
  double? toProfit;
  double? farmerProfitPer;

  String? farmerCode;
  String? farmerName;
  int? docTypeId;
  String? docTypeName;
  String? breedName;
  String? brandName;

  BatchSingleViewModel({
    this.id,
    this.companyId,
    this.masterBatchId,
    this.farmerId,
    this.cfStandardId,
    this.flockOpenDate,
    this.receivedDate,
    this.flockNo,
    this.docBreedId,
    this.hatcheryId,
    this.docBreedName,
    this.startingDocQty,
    this.boxMortality,
    this.totalDocNo,
    this.liveDocNo,
    this.docWeight,
    this.docCondition,
    this.remarks,
    this.status,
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
    this.brandName,
    this.breedName,
    this.docTypeId,
    this.docTypeName,
    this.farmerCode,
    this.farmerName,
    this.masterBatchNo,
  });

  factory BatchSingleViewModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};
    final doc = json['doc'] ?? {};
    final lookup = json['lookup'] ?? {};
    final brand = json['brand'] ?? {};
    final master = json['master_batch'] ?? {};

    return BatchSingleViewModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      companyId: int.tryParse(json['company_id']?.toString() ?? ''),
      masterBatchId: int.tryParse(json['company_id']?.toString() ?? ''),

      farmerId: int.tryParse(json['farmer_id']?.toString() ?? ''),
      cfStandardId: int.tryParse(json['cf_standard_id']?.toString() ?? ''),

      flockOpenDate: json['flock_open_date']?.toString() ?? '',
      receivedDate: json['received_date']?.toString() ?? '',
      flockNo: json['flock_no']?.toString() ?? '',

      docBreedId: int.tryParse(json['doc_breed_id']?.toString() ?? ''),
      hatcheryId: int.tryParse(json['hatchery_id']?.toString() ?? ''),
      docBreedName: json['doc_breed_name']?.toString() ?? '',

      startingDocQty: json['starting_doc_qty']?.toString() ?? '',
      boxMortality: json['box_mortality']?.toString() ?? '',
      totalDocNo: int.tryParse(json['total_doc_no']?.toString() ?? ''),
      liveDocNo: int.tryParse(json['live_doc_no']?.toString() ?? ''),
      docWeight: int.tryParse(json['doc_weight']?.toString() ?? ''),
      docCondition: json['doc_condition']?.toString() ?? '',
      remarks: json['remarks']?.toString() ?? '',
      status: int.tryParse(json['status']?.toString() ?? ''),

      docPrice: double.tryParse(json['doc_price']?.toString() ?? ''),
      feedActualCost: double.tryParse(
        json['feed_actual_cost']?.toString() ?? '',
      ),
      docActualCost: double.tryParse(json['doc_actual_cost']?.toString() ?? ''),

      fcrFrom1: double.tryParse(json['fcr_from1']?.toString() ?? ''),
      fcrTo1: double.tryParse(json['fcr_to1']?.toString() ?? ''),
      fcrBonus1: double.tryParse(json['fcr_bonus1']?.toString() ?? ''),

      fcrFrom2: double.tryParse(json['fcr_from2']?.toString() ?? ''),
      fcrTo2: double.tryParse(json['fcr_to2']?.toString() ?? ''),
      fcrBonus2: double.tryParse(json['fcr_bonus2']?.toString() ?? ''),

      feedPrice: double.tryParse(json['feed_price']?.toString() ?? ''),
      administratorCost: double.tryParse(
        json['administrator_cost']?.toString() ?? '',
      ),
      targetProductionCost: double.tryParse(
        json['target_production_cost']?.toString() ?? '',
      ),
      targetCostBonus: double.tryParse(
        json['target_cost_bonus']?.toString() ?? '',
      ),

      minGrowingCharge: double.tryParse(
        json['min_growing_charge']?.toString() ?? '',
      ),
      maxGrowingCharge: double.tryParse(
        json['max_growing_charge']?.toString() ?? '',
      ),

      salesRate: double.tryParse(json['sales_rate']?.toString() ?? ''),
      salesRateBonus: double.tryParse(
        json['sales_rate_bonus']?.toString() ?? '',
      ),
      shortBirdPenalty: double.tryParse(
        json['short_bird_penalty']?.toString() ?? '',
      ),

      serviceCharge: double.tryParse(json['service_charge']?.toString() ?? ''),
      medicineCost: double.tryParse(json['medicine_cost']?.toString() ?? ''),
      feedCost: double.tryParse(json['feed_cost']?.toString() ?? ''),

      growingCharge: double.tryParse(json['growing_charge']?.toString() ?? ''),
      minimumGrowingCharge: double.tryParse(
        json['minimum_growing_charge']?.toString() ?? '',
      ),
      incentiveIncrease: double.tryParse(
        json['incentive_increase']?.toString() ?? '',
      ),
      incentiveDecrease: double.tryParse(
        json['incentive_decrease']?.toString() ?? '',
      ),

      subsidyDate: json['subsidy_date']?.toString() ?? '',
      subsidyAmount: double.tryParse(json['subsidy_amount']?.toString() ?? ''),
      farmMigrationCost: double.tryParse(
        json['farm_migration_cost']?.toString() ?? '',
      ),

      isFlockClosed: int.tryParse(json['is_flock_closed']?.toString() ?? ''),
      isBillProcessed: int.tryParse(
        json['is_bill_processed']?.toString() ?? '',
      ),

      flockCloseDate: json['flock_close_date']?.toString() ?? '',
      billProcessDate: json['bill_process_date']?.toString() ?? '',

      buyBackPrice: double.tryParse(json['buy_back_price']?.toString() ?? ''),
      fromRate: double.tryParse(json['from_rate']?.toString() ?? ''),
      toRate: double.tryParse(json['to_rate']?.toString() ?? ''),
      farmerWillGet: double.tryParse(json['farmer_will_get']?.toString() ?? ''),
      fromProfit: double.tryParse(json['from_profit']?.toString() ?? ''),
      toProfit: double.tryParse(json['to_profit']?.toString() ?? ''),
      farmerProfitPer: double.tryParse(
        json['farmer_profit_per']?.toString() ?? '',
      ),

      // Farmer Information
      farmerCode: farmer['farmer_code']?.toString() ?? '',
      farmerName: farmInfo['farmer_name']?.toString() ?? '',

      // DOC Information
      docTypeId: int.tryParse(doc['id']?.toString() ?? ''),
      docTypeName: doc['farm_type']?.toString() ?? '',

      // Breed Information
      breedName: lookup['lookup_value']?.toString() ?? '',

      // Brand Information
      brandName: brand['brand_name']?.toString() ?? '',
      //master batch information
      masterBatchNo: master['batch_no']?.toString() ?? '',
    );
  }
}
