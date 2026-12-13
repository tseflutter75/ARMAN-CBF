class DealerListModel {
  final int id;
  final String dealerName;
  final String districtName; // region
  final int districtID;
  final String cityName; // brach
  final int cityID;

  DealerListModel({
    required this.id,
    required this.dealerName,
    required this.districtName,
    required this.districtID,
    required this.cityName,
    required this.cityID,
  });

  factory DealerListModel.fromJson(Map<String, dynamic> json) {
    final region = json['region'] ?? {};
    final branch = json['branch'] ?? {};
    return DealerListModel(
      id: json['id'] ?? 0,
      dealerName: json['cluster_name'] ?? " ",
      districtName: region['region_name'] ?? " ",
      districtID: region['id'] ?? 0,
      cityName: branch['branch_name'] ?? " ",
      cityID: branch['id'] ?? 0,
    );
  }
}
