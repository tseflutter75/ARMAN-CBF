class DeathActivityByFlockModel {
  final int? id;
  final String activityDate;
  final int ageDay;
  final int totalBird;
  final int todayDead;
  final double deadPercentage;
  final int birdStock;
  final String? shedCode;

  DeathActivityByFlockModel({
    this.id,
    required this.activityDate,
    required this.ageDay,
    required this.totalBird,
    required this.todayDead,
    required this.deadPercentage,
    required this.birdStock,
    this.shedCode,
  });

  factory DeathActivityByFlockModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farmarCode = json['flock']['farm'] ?? {};
    return DeathActivityByFlockModel(
      id: json['id'] ?? 0,
      shedCode: farmarCode['farmer_code'] ?? "",
      activityDate: json['activity_date'] ?? "",
      todayDead: json['total_dead_today'] ?? 0,
      ageDay: json['age_day'] ?? 0,
      birdStock: json['total_firm_bird'] ?? 0,
      deadPercentage: (json['death_percentage'] as num?)?.toDouble() ?? 0.0,
      totalBird: flock['total_doc_no'] ?? 0,
    );
  }
}
