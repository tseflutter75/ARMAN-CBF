class MortalityRatioModel {
  int? id;
  String? zoneName;
  String? category; // 5per_above, 4per_below...
  String? percentage;
  int? totalFlock;

  List<int>? flockIds;

  MortalityRatioModel({
    this.id,
    this.zoneName,
    this.category,
    this.percentage,
    this.totalFlock,

    this.flockIds,
  });

  factory MortalityRatioModel.fromJson({
    required Map<String, dynamic> zone,
    required String category,
    required Map<String, dynamic> item,
  }) {
    return MortalityRatioModel(
      id: zone['zone_id'],
      zoneName: zone['zone_name'],
      category: category,
      percentage: item['percentage'] ?? "",
      totalFlock: item['totalFlock'] ?? 0,
      flockIds: List<int>.from(item['flockIds'] ?? []),
    );
  }
}
