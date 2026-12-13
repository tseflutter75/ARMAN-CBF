class DocType {
  int? regionId;
  String? regionName;

  int? broilerId;
  int? broilerCount;

  int? gcBroilerId;
  int? gcBroilerCount;

  int? colorBirdId;
  int? colorBirdCount;

  DocType({
    this.regionId,
    this.regionName,
    this.broilerId,
    this.broilerCount,
    this.gcBroilerId,
    this.gcBroilerCount,
    this.colorBirdId,
    this.colorBirdCount,
  });

  factory DocType.fromJson(Map<String, dynamic> json) {
    final broiler = json['Broiler'] ?? {};
    final gcBroiler = json['GC-Broiler'] ?? {};
    final colorBird = json['Color Bird'] ?? {};

    return DocType(
      regionId: int.tryParse(json['region_id']?.toString() ?? ''),
      regionName: json['region_name'] ?? "",

      broilerId: broiler['id'] ?? 0,
      broilerCount: broiler['count'] ?? 0,

      gcBroilerId: gcBroiler['id'] ?? 0,
      gcBroilerCount: gcBroiler['count'] ?? 0,

      colorBirdId: colorBird['id'] ?? 0,
      colorBirdCount: colorBird['count'] ?? 0,
    );
  }
}
