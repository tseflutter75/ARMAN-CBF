class DealerWiseLiveBirdsModel {
  int? id;
  int? farmerId;
  String? flockNo;
  String? flockOpenDate;
  int? age;
  String? farmerCode;
  String? farmerName;

  DealerWiseLiveBirdsModel({
    this.id,
    this.farmerId,
    this.flockNo,
    this.flockOpenDate,
    this.age,
    this.farmerCode,
    this.farmerName,
  });

  factory DealerWiseLiveBirdsModel.fromJson(Map<String, dynamic> json) {
    return DealerWiseLiveBirdsModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmerId: int.tryParse(json['farmer_id']?.toString() ?? ''),
      flockNo: json['flock_no']?.toString() ?? '',
      flockOpenDate: json['flock_open_date']?.toString() ?? '',
      age: int.tryParse(json['age']?.toString() ?? ''),
      farmerCode: json['farmer']?['farmer_code']?.toString() ?? '',
      farmerName:
          json['farmer']?['farm_info']?['farmer_name']?.toString() ?? '',
    );
  }
}
