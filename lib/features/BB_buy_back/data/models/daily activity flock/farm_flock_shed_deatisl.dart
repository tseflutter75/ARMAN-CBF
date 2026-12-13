class FarmFlockShedDetailsModel {
  final int? ageDay;
  final String? activityDate;
  final String? birdType;
  final int? totalBird;
  final String? totalDead;
  final int? feedStock;
  final int? totalFeedWeightIssued;
  final int? totalFeedWeightUsed;
  final int? averageBodyWeight;
  final int? weightStd;
  final int? cumStd;
  final int? cumActual;
  final double? fcrStd;
  final double? fcr;

  FarmFlockShedDetailsModel({
    this.ageDay,
    this.activityDate,
    this.birdType,
    this.totalBird,
    this.totalDead,
    this.feedStock,
    this.totalFeedWeightIssued,
    this.totalFeedWeightUsed,
    this.averageBodyWeight,
    this.weightStd,
    this.cumStd,
    this.cumActual,
    this.fcrStd,
    this.fcr,
  });

  factory FarmFlockShedDetailsModel.fromJson(Map<String, dynamic> json) {
    return FarmFlockShedDetailsModel(
      ageDay: json['age_day'],
      activityDate: json['activity_date']?.toString(),
      birdType: json['bird_type']?.toString(),
      totalBird: json['total_bird'],
      totalDead: json['total_dead']?.toString(),
      feedStock: json['feed_stock'],
      totalFeedWeightIssued: json['total_feed_weight_issued'],
      totalFeedWeightUsed: json['total_feed_weight_used'],
      averageBodyWeight: json['average_body_weight'],
      weightStd: json['weight_std'],
      cumStd: json['cum_std'],
      cumActual: json['cum_actual'],
      fcrStd: (json['fcr_std'] as num?)?.toDouble(),
      fcr: (json['fcr'] as num?)?.toDouble(),
    );
  }
}
