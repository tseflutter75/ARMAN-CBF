class ActiveFarmZoneModel {
  int? regionId;
  String? regionName;
  int? activeFarms;

  ActiveFarmZoneModel({this.regionId, this.regionName, this.activeFarms});

  ActiveFarmZoneModel.fromJson(Map<String, dynamic> json) {
    regionId = json['region_id'] ?? 0;
    regionName = json['region_name'] ?? "";
    activeFarms = json['active_farms'] ?? 0;
  }
}
