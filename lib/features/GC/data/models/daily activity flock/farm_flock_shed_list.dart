class FarmFlockShedListModel {
  final int? id;
  final String? flockNo;
  final String? flockOpenDate;
  final String? farmName;
  final String? farmerCode;

  FarmFlockShedListModel({
    this.id,
    this.flockNo,
    this.farmName,
    this.flockOpenDate,
    this.farmerCode,
  });

  factory FarmFlockShedListModel.fromJson(Map<String, dynamic> json) {
    return FarmFlockShedListModel(
      id: json['id'] ?? 0,
      flockNo: json['flock_no'] ?? "",
      farmName: json['farm_name'] ?? "",
      flockOpenDate: json['flock_open_date'] ?? "",
      farmerCode: json['farmer_code'] ?? "",
    );
  }
}
