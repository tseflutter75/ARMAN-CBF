class BatchInfoCreateModel {
  int? id;
  int? farmID;
  String? openDate;
  String? batchNo;
  String? farmerName;

  int? breedsId;
  String? breedName;

  int? hatcheriesId;
  String? hatcheriesName;

  BatchInfoCreateModel({
    this.farmID,
    this.id,
    this.openDate,
    this.batchNo,
    this.farmerName,

    this.breedsId,
    this.breedName,
    this.hatcheriesId,
    this.hatcheriesName,
  });

  factory BatchInfoCreateModel.fromJson(Map<String, dynamic> json) {
    final farmsMaster = json['masterBatchFarmInfo'] ?? {};
    final farmInfoMaster = farmsMaster['farm_info'] ?? {};
    final agreementTypes = json['agreement_types'] ?? {};
    final breeds = json['breeds'] ?? {};
    final hatcheries = json['hatcheries'] ?? {};

    return BatchInfoCreateModel(
      id: farmsMaster['id'] ?? 0,
      farmID: farmsMaster['farm_id'] ?? 0,
      openDate: farmsMaster['open_date'] ?? "",
      batchNo: farmsMaster['batch_no'] ?? "",
      farmerName: farmInfoMaster['farmer_name'] ?? "",

      breedsId: breeds['id'] ?? 0,
      breedName: breeds['lookup_value'] ?? "",
      hatcheriesId: hatcheries['id'] ?? 0,
      hatcheriesName: hatcheries['brand_name'] ?? "",
    );
  }
}
