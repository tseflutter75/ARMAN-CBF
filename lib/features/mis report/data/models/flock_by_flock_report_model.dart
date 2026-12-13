class FlockByFlockReportModel {
  int? flockId;
  String? farmer;
  String? shedCode;
  String? flockNo;
  String? docType;
  int? ageDay;
  int? housing;
  int? death;
  double? deathPercent;
  int? sold;
  int? live;

  FlockByFlockReportModel({
    this.flockId,
    this.farmer,
    this.shedCode,
    this.flockNo,
    this.docType,
    this.ageDay,
    this.housing,
    this.death,
    this.deathPercent,
    this.sold,
    this.live,
  });

  factory FlockByFlockReportModel.fromJson(Map<String, dynamic> json) {
    return FlockByFlockReportModel(
      flockId: json['flock_id'] as int? ?? 0,
      farmer: json['farmer']?.toString() ?? '',
      shedCode: json['shed_code']?.toString() ?? '',
      flockNo: json['flock_no']?.toString() ?? '',
      docType: json['doc_type']?.toString() ?? '',
      ageDay: json['age_day'] as int? ?? 0,
      housing: json['housing'] as int? ?? 0,
      death: json['death'] as int? ?? 0,
      deathPercent: (json['death_percent'] as num?)?.toDouble() ?? 0.0,
      sold: json['sold'] as int? ?? 0,
      live: json['live'] as int? ?? 0,
    );
  }
}
