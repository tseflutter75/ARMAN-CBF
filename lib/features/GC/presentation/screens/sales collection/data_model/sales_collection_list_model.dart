class SalesCollectionListModel {
  // Main fields
  int? id;
  int? flockId;
  int? farmId;
  int? shedId;
  int? bankId;
  int? customerId;

  String? collectionDate;
  double? collectionAmount;
  String? collectionMode;
  String? remarks;
  int? status;

  // Flock
  String? flockNo;

  // Farm
  String? farmerName;

  // Shed
  String? farmerCode;

  // Customer
  String? partyName;

  SalesCollectionListModel({
    this.id,
    this.flockId,
    this.farmId,
    this.shedId,
    this.bankId,
    this.customerId,
    this.collectionDate,
    this.collectionAmount,
    this.collectionMode,
    this.status,
    this.remarks,
    this.flockNo,
    this.farmerName,
    this.farmerCode,
    this.partyName,
  });

  factory SalesCollectionListModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farm = json['farm'] ?? {};
    final shed = json['shed'] ?? {};
    final customer = json['customer'] ?? {};

    return SalesCollectionListModel(
      id: int.tryParse(json['id'].toString()),
      flockId: int.tryParse(json['flock_id'].toString()),
      farmId: int.tryParse(json['farm_id'].toString()),
      shedId: int.tryParse(json['shed_id'].toString()),
      bankId: int.tryParse(json['bank_id'].toString()),
      customerId: int.tryParse(json['customer_id'].toString()),

      collectionDate: json['collection_date']?.toString(),
      collectionAmount: double.tryParse(json['collection_amount'].toString()),
      collectionMode: json['collection_mode']?.toString(),
      remarks: json['remarks']?.toString(),
      status: int.tryParse(json['status'].toString()),

      flockNo: flock['flock_no']?.toString(),
      farmerName: farm['farmer_name']?.toString(),
      farmerCode: shed['farmer_code']?.toString(),
      partyName: customer['party_name']?.toString(),
    );
  }
}
