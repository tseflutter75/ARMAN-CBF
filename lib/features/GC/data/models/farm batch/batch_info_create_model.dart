class BatchInfoCreateModel {
  int? id;
  String? farmerCode;
  int? farmID;
  String? farmerName;

  // String? openDate;
  // String? batchNo;

  int? breedsId;
  String? breedName;

  int? hatcheriesId;
  String? hatcheriesName;

  BatchInfoCreateModel({
    this.id,
    this.farmerCode,
    this.farmID,
    this.farmerName,

    // this.openDate,
    // this.batchNo,
    this.breedsId,
    this.breedName,
    this.hatcheriesId,
    this.hatcheriesName,
  });

  factory BatchInfoCreateModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmers'] ?? {};
    final farmInfoMaster = farmer['farm_info'] ?? {};
    final breeds = json['breeds'] ?? {};
    final hatcheries = json['hatcheries'] ?? {};

    return BatchInfoCreateModel(
      id: farmer['id'] ?? 0,
      farmID: farmer['farm_id'] ?? 0,
      farmerCode: farmer['farmer_code'] ?? "",
      farmerName: farmInfoMaster['farmer_name'] ?? "",

      // openDate: farmsMaster['open_date'] ?? "",
      // batchNo: farmsMaster['batch_no'] ?? "",
      breedsId: breeds['id'] ?? 0,
      breedName: breeds['lookup_value'] ?? "",
      hatcheriesId: hatcheries['id'] ?? 0,
      hatcheriesName: hatcheries['brand_name'] ?? "",
    );
  }
}
