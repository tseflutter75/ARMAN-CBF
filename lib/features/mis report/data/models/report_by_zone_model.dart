class ZoneByReport {
  String? farmer;
  String? flockNo;
  String? docType;
  int? ageDay;
  int? housing;
  int? death;
  double? deathPercent;
  int? sold;
  int? live;

  ZoneByReport({
    this.farmer,
    this.flockNo,
    this.docType,
    this.ageDay,
    this.housing,
    this.death,
    this.deathPercent,
    this.sold,
    this.live,
  });

  factory ZoneByReport.fromJson(Map<String, dynamic> json) {
    return ZoneByReport(
      farmer: json['farmer']?.toString() ?? "",
      flockNo: json['flock_no']?.toString() ?? "",
      docType: json['doc_type']?.toString() ?? "",
      ageDay: (json['age_day'] as num?)?.toInt() ?? 0,
      housing: (json['housing'] as num?)?.toInt() ?? 0,
      death: (json['death'] as num?)?.toInt() ?? 0,
      deathPercent: (json['death_percent'] as num?)?.toDouble() ?? 0.0,
      sold: (json['sold'] as num?)?.toInt() ?? 0,
      live: (json['live'] as num?)?.toInt() ?? 0,
    );
  }
}
