class SalesCollectionEditableDataModel {
  // Collection information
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

  // Flock information
  String? flockNo;

  // Farm information
  String? farmerName;

  // Shed information
  String? farmerCode;

  // Customer information
  String? partyName;

  // Bank information
  String? bankName;
  String? branchName;

  // Dropdown IDs and names
  int? farmerId;
  int? farmerInfoId;
  String? dropdownFarmerCode;
  int? farmInfoId;
  String? dropdownFarmerName;

  int? partyDropdownId;
  String? partyDropdownName;

  int? bankDropdownId;
  String? bankDropdownName;

  SalesCollectionEditableDataModel({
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
    this.branchName,
    this.farmerId,
    this.farmerInfoId,
    this.dropdownFarmerCode,
    this.farmInfoId,
    this.dropdownFarmerName,
    this.partyDropdownId,
    this.partyDropdownName,
    this.bankDropdownId,
    this.bankDropdownName,
  });

  factory SalesCollectionEditableDataModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farm = json['farm'] ?? {};
    final shed = json['shed'] ?? {};
    final customer = json['customer'] ?? {};
    final bankInfo = json['bank_info'] ?? {};

    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return SalesCollectionEditableDataModel(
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

      // Selected flock information
      flockNo: flock['flock_no']?.toString(),

      // Selected farm information
      farmerName: farm['farmer_name']?.toString(),

      // Selected shed information
      farmerCode: shed['farmer_code']?.toString(),

      // Selected customer information
      partyName: customer['party_name']?.toString(),

      // Selected bank information
      bankName: bankInfo['bank_name']?.toString(),
      branchName: bankInfo['branch_name']?.toString(),

      // Flock dropdown information
      farmerId: int.tryParse('${json['farmer_id']}'),
      farmerInfoId: int.tryParse('${farmer['id']}'),
      dropdownFarmerCode: farmer['farmer_code']?.toString(),
      farmInfoId: int.tryParse('${farmInfo['id']}'),
      dropdownFarmerName: farmInfo['farmer_name']?.toString(),

      // Party dropdown
      partyDropdownId: int.tryParse('${json['id']}'),
      partyDropdownName: json['party_name']?.toString(),

      // Bank dropdown
      bankDropdownId: int.tryParse('${json['id']}'),
      bankDropdownName: json['bank_name']?.toString(),
    );
  }
}
