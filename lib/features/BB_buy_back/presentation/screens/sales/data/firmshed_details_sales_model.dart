class FirmshedDetailsSalesModel {
  final int? totalLiveBird;
  final int? totalSoldBird;
  final int? balanced;

  FirmshedDetailsSalesModel({
    this.totalLiveBird,
    this.totalSoldBird,
    this.balanced,
  });

  factory FirmshedDetailsSalesModel.fromJson(Map<String, dynamic> json) {
    return FirmshedDetailsSalesModel(
      totalLiveBird: int.tryParse(json['total_live_birds'].toString()) ?? 0,
      totalSoldBird: int.tryParse(json['total_sold_birds'].toString()) ?? 0,
      balanced: int.tryParse(json['balanced_birds'].toString()) ?? 0,
    );
  }
}
