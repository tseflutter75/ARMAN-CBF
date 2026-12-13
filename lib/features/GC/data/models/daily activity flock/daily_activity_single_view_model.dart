class FarmActivitySingleListModel {
  //flcok
  int? id;
  int? flockId;
  String? flockName;
  String? farmerCode;
  String? flockNo;
  int? ageDay;
  String? activityDate;
  String? birdType;

  // mortaltiy
  int? totalDeadToday;
  int? totalBird;
  int? totalDead;
  double? deadPercentage;
  int? totalFirmBird;

  int? causeOfDeadId;
  String? causeOfDeadName;
  String? naturalDead;
  String? culledDead;
  String? temperature;
  String? humidity;
  String? veterinaryMedicine;

  // feed
  int? issueItemId;
  String? itemName;
  int? totalFeedWeightUsedToday;

  int? feedStockOpening;

  int? totalFeedWeightIssued;
  int? totalFeedWeightUsed;
  int? averageBodyWeight;
  double? feedUsedKg;
  // int? feedStock;

  // weight
  int? totalGainedWeightToday;
  int? weightStd;
  int? isSanitized;
  double? fcrStd;
  double? fcr;
  int? status;

  FarmActivitySingleListModel({
    this.id,
    this.flockId,
    this.flockName,
    this.farmerCode,
    this.flockNo,
    this.ageDay,
    this.activityDate,
    this.birdType,
    this.totalDeadToday,
    this.totalBird,
    this.totalDead,
    this.deadPercentage,
    this.totalFirmBird,
    this.causeOfDeadId,
    this.causeOfDeadName,
    this.naturalDead,
    this.culledDead,
    this.temperature,
    this.humidity,
    this.veterinaryMedicine,
    this.issueItemId,
    this.itemName,
    this.totalFeedWeightUsedToday,

    this.feedStockOpening,
    this.totalFeedWeightIssued,
    this.totalFeedWeightUsed,
    this.averageBodyWeight,
    this.feedUsedKg,
    // this.feedStock,
    this.totalGainedWeightToday,
    this.weightStd,
    this.isSanitized,
    this.fcrStd,
    this.fcr,
    this.status,
  });

  factory FarmActivitySingleListModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] ?? {};
    final causeOfDead = json['lookup'] ?? {};
    final flock = json['flock'] ?? {};
    final farmarCode = json['flock']['farmer'] ?? {};
    final flockName = json['flock']['farmer']['farm_info'] ?? {};
    final birdType = json['flock']['doc'] ?? {};

    return FarmActivitySingleListModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      flockId: int.tryParse(json['flock_id'].toString()) ?? 0,
      flockName: flockName['farmer_name'] ?? "",
      flockNo: flock['flock_no'] ?? "",
      farmerCode: farmarCode['farmer_code'] ?? "",
      ageDay: int.tryParse(json['age_day'].toString()) ?? 0,
      activityDate: json['activity_date']?.toString() ?? "",
      birdType: birdType['doc_type'] ?? "",

      totalDeadToday: int.tryParse(json['total_dead_today'].toString()) ?? 0,
      totalBird: int.tryParse(json['total_bird'].toString()) ?? 0,
      totalDead: int.tryParse(json['total_dead'].toString()) ?? 0,
      deadPercentage:
          double.tryParse(json['dead_percentage'].toString()) ?? 0.0,
      totalFirmBird: int.tryParse(json['total_firm_bird'].toString()) ?? 0,

      causeOfDeadId: causeOfDead['id'] ?? 0,
      causeOfDeadName: causeOfDead['lookup_value'] ?? "",

      naturalDead: json['natural_dead']?.toString() ?? "",
      culledDead: json['culled_dead']?.toString() ?? "",
      temperature: json['temperature']?.toString() ?? "",
      humidity: json['humidity']?.toString() ?? "",
      veterinaryMedicine: json['veterinary_medicine']?.toString() ?? "",

      issueItemId: item['id'] ?? 0,
      itemName: item['item_name'] ?? "",
      totalFeedWeightUsedToday:
          int.tryParse(json['total_feed_weight_used_today'].toString()) ?? 0,
      feedUsedKg: double.tryParse(json['feed_used_kg'].toString()) ?? 0.0,

      feedStockOpening:
          int.tryParse(json['feed_stock_opening'].toString()) ?? 0,

      totalFeedWeightIssued:
          int.tryParse(json['total_feed_weight_issued'].toString()) ?? 0,
      totalFeedWeightUsed:
          int.tryParse(json['total_feed_weight_used'].toString()) ?? 0,
      averageBodyWeight:
          int.tryParse(json['average_body_weight'].toString()) ?? 0,

      // feedStock: int.tryParse(json['feed_stock'].toString()) ?? 0,
      totalGainedWeightToday:
          int.tryParse(json['total_gained_weight_today'].toString()) ?? 0,
      weightStd: int.tryParse(json['weight_std'].toString()) ?? 0,
      isSanitized: int.tryParse(json['is_sanitized'].toString()) ?? 0,

      fcrStd: double.tryParse(json['fcr_std'].toString()) ?? 0.0,
      fcr: double.tryParse(json['fcr'].toString()) ?? 0.0,

      status: int.tryParse(json['status'].toString()) ?? 0,
    );
  }
}
