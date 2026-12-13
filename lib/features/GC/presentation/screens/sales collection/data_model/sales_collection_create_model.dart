class SalesCollectionCreateModel {
  // Dealer farm batch
  int? id;
  int? masterBatchId;
  int? farmerId;
  String? flockNo;

  int? farmerInfoId;
  int? farmId;
  String? farmerCode;

  int? farmInfoId;
  String? farmerName;

  // Party customer
  int? partyId;
  String? partyName;

  // bank
  int? bankid;
  String? bankName;

  SalesCollectionCreateModel({
    this.id,
    this.masterBatchId,
    this.farmerId,
    this.flockNo,
    this.farmerInfoId,
    this.farmId,
    this.farmerCode,
    this.farmInfoId,
    this.farmerName,
    this.partyId,
    this.partyName,
    this.bankName,
    this.bankid,
  });

  factory SalesCollectionCreateModel.fromJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return SalesCollectionCreateModel(
      id: int.tryParse(json['id'].toString()),
      masterBatchId: int.tryParse(json['master_batch_id'].toString()),
      farmerId: int.tryParse(json['farmer_id'].toString()),
      flockNo: json['flock_no']?.toString(),

      farmerInfoId: int.tryParse(farmer['id'].toString()),
      farmId: int.tryParse(farmer['farm_id'].toString()),
      farmerCode: farmer['farmer_code']?.toString(),

      farmInfoId: int.tryParse(farmInfo['id'].toString()),
      farmerName: farmInfo['farmer_name']?.toString(),

      partyId: int.tryParse(json['id'].toString()),
      partyName: json['party_name']?.toString(),

      bankid: int.tryParse(json['id'].toString()),
      bankName: json['bank_name']?.toString(),
    );
  }
}
