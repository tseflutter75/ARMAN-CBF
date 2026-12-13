class DealerFilterModel {
  int? id;
  String? farmerName;

  DealerFilterModel({this.id, this.farmerName});

  factory DealerFilterModel.fromJson(Map<String, dynamic> json) {
    return DealerFilterModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmerName: json['farmer_name']?.toString() ?? '',
    );
  }
}
