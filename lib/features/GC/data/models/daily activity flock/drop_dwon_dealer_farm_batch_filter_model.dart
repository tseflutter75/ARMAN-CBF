class FlockFilterModel {
  final int? flockId;
  final String? label;

  FlockFilterModel({this.flockId, this.label});

  factory FlockFilterModel.fromJson(Map<String, dynamic> json) {
    return FlockFilterModel(flockId: json['flock_id'], label: json['label']);
  }
}
