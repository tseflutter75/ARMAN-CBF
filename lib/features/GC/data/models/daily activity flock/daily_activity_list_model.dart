class DailyActivityModel {
  final int? id;
  final String activityDate;
  final String? shedNo;
  final int ageDay;
  final int totalBird;
  final int todayDead;
  final double deadPercentage;
  final int birdStock;

  DailyActivityModel({
    this.id,
    required this.activityDate,
    this.shedNo,
    required this.ageDay,
    required this.totalBird,
    required this.todayDead,
    required this.deadPercentage,
    required this.birdStock,
  });

  factory DailyActivityModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farmarCode = json['flock']['farmer'] ?? {};
    return DailyActivityModel(
      id: json['id'] ?? 0,
      activityDate: json['activity_date'] ?? "",
      ageDay: json['age_day'] ?? 0,
      totalBird: flock['total_doc_no'] ?? 0,
      shedNo: farmarCode['farmer_code'] ?? "",
      todayDead: json['total_dead_today'] ?? 0,
      deadPercentage: (json['dead_percentage'] as num).toDouble(),
      birdStock: json['total_firm_bird'] ?? 0,
    );
  }
}
