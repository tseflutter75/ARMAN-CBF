class SalesCollectionSingleViewModel {
  int? id;
  int? flockId;
  int? farmId;
  int? shedId;
  int? bankId;
  int? customerId;

  String? collectionDate;
  double? collectionAmount;
  int? collectionMode;
  String? remarks;

  String? flockNo;
  String? farmerName;
  String? farmerCode;
  String? partyName;
  String? bankName;

  SalesCollectionSingleViewModel({
    this.id,
    this.flockId,
    this.farmId,
    this.shedId,
    this.bankId,
    this.customerId,
    this.collectionDate,
    this.collectionAmount,
    this.collectionMode,
    this.remarks,
    this.flockNo,
    this.farmerName,
    this.farmerCode,
    this.partyName,
    this.bankName,
  });

  factory SalesCollectionSingleViewModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farm = json['farm'] ?? {};
    final shed = json['shed'] ?? {};
    final customer = json['customer'] ?? {};
    final bankInfo = json['bank_info'] ?? {};

    return SalesCollectionSingleViewModel(
      id: int.tryParse('${json['id']}'),
      flockId: int.tryParse('${json['flock_id']}'),
      farmId: int.tryParse('${json['farm_id']}'),
      shedId: int.tryParse('${json['shed_id']}'),
      bankId: int.tryParse('${json['bank_id']}'),
      customerId: int.tryParse('${json['customer_id']}'),

      collectionDate: json['collection_date']?.toString(),
      collectionAmount: double.tryParse('${json['collection_amount']}'),
      collectionMode: int.tryParse('${json['collection_mode']}'),
      remarks: json['remarks']?.toString(),

      flockNo: flock['flock_no']?.toString(),
      farmerName: farm['farmer_name']?.toString(),
      farmerCode: shed['farmer_code']?.toString(),
      partyName: customer['party_name']?.toString(),
      bankName: bankInfo['bank_name']?.toString(),
    );
  }
}
