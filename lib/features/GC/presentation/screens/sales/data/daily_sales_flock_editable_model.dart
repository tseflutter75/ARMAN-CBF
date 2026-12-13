class DailySalesEditModel {
  // Editable Data
  int? id;
  int? companyId;
  int? flockId;
  int? partyType;
  int? partyId;
  int? salesType;
  int? birdConditionId;

  int? totalLiveBirds;
  int? balancedBirds;
  int? totalSoldBirds;
  int? quantity;
  int? rate;
  int? totalWeight;
  int? totalRate;
  int? collectionAmount;
  int? dueAmount;
  int? status;

  String? salesDate;
  String? customerName;
  String? customerMobile;
  String? remarks;

  // Flock Data
  String? flockNo;
  int? farmerId;
  int? farmId;
  String? farmerCode;
  String? farmerName;

  // Party Data
  String? partyName;
  String? mobileNo;

  // Health Condition
  String? healthConditionName;

  // Dropdown Lists
  List<DailySalesEditModel> flocks;
  List<DailySalesEditModel> partys;
  List<DailySalesEditModel> healthConditions;

  DailySalesEditModel({
    this.id,
    this.companyId,
    this.flockId,
    this.partyType,
    this.partyId,
    this.salesType,
    this.birdConditionId,
    this.totalLiveBirds,
    this.balancedBirds,
    this.totalSoldBirds,
    this.quantity,
    this.rate,
    this.totalWeight,
    this.totalRate,
    this.collectionAmount,
    this.dueAmount,
    this.status,
    this.salesDate,
    this.customerName,
    this.customerMobile,
    this.remarks,
    this.flockNo,
    this.farmerId,
    this.farmId,
    this.farmerCode,
    this.farmerName,
    this.partyName,
    this.mobileNo,
    this.healthConditionName,
    this.flocks = const [],
    this.partys = const [],
    this.healthConditions = const [],
  });

  factory DailySalesEditModel.fromJson(Map<String, dynamic> json) {
    final editable = json['editable_data'] ?? {};

    return DailySalesEditModel(
      id: int.tryParse(editable['id']?.toString() ?? ''),
      companyId: int.tryParse(editable['company_id']?.toString() ?? ''),
      flockId: int.tryParse(editable['flock_id']?.toString() ?? ''),
      partyType: int.tryParse(editable['party_type']?.toString() ?? ''),
      partyId: int.tryParse(editable['party_id']?.toString() ?? ''),
      salesType: int.tryParse(editable['sales_type']?.toString() ?? ''),
      birdConditionId: int.tryParse(
        editable['bird_condition_id']?.toString() ?? '',
      ),
      totalLiveBirds: int.tryParse(
        editable['total_live_birds']?.toString() ?? '',
      ),
      balancedBirds: int.tryParse(editable['balanced_birds']?.toString() ?? ''),
      totalSoldBirds: int.tryParse(
        editable['total_sold_birds']?.toString() ?? '',
      ),
      quantity: int.tryParse(editable['quantity']?.toString() ?? ''),
      rate: int.tryParse(editable['rate']?.toString() ?? ''),
      totalWeight: int.tryParse(editable['total_weight']?.toString() ?? ''),
      totalRate: int.tryParse(editable['total_rate']?.toString() ?? ''),
      collectionAmount: int.tryParse(
        editable['collection_amount']?.toString() ?? '',
      ),
      dueAmount: int.tryParse(editable['due_amount']?.toString() ?? ''),
      status: int.tryParse(editable['status']?.toString() ?? ''),

      salesDate: editable['sales_date']?.toString() ?? '',
      customerName: editable['customer_name']?.toString() ?? '',
      customerMobile: editable['customer_mobile']?.toString() ?? '',
      remarks: editable['remarks']?.toString() ?? '',

      flocks: (json['flocks'] as List? ?? [])
          .map((e) => DailySalesEditModel.fromFlockJson(e))
          .toList(),

      partys: (json['partys'] as List? ?? [])
          .map((e) => DailySalesEditModel.fromPartyJson(e))
          .toList(),

      healthConditions: (json['healthConditions'] as List? ?? [])
          .map((e) => DailySalesEditModel.fromHealthJson(e))
          .toList(),
    );
  }

  // Flock Dropdown
  factory DailySalesEditModel.fromFlockJson(Map<String, dynamic> json) {
    final farmer = json['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return DailySalesEditModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      farmerId: int.tryParse(json['farmer_id']?.toString() ?? ''),
      flockNo: json['flock_no']?.toString() ?? '',
      farmId: int.tryParse(farmer['farm_id']?.toString() ?? ''),
      farmerCode: farmer['farmer_code']?.toString() ?? '',
      farmerName: farmInfo['farmer_name']?.toString() ?? '',
    );
  }

  // Party Dropdown
  factory DailySalesEditModel.fromPartyJson(Map<String, dynamic> json) {
    return DailySalesEditModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      partyName: json['party_name']?.toString() ?? '',
      mobileNo: json['mobile_no']?.toString() ?? '',
    );
  }

  // Health Condition Dropdown
  factory DailySalesEditModel.fromHealthJson(Map<String, dynamic> json) {
    return DailySalesEditModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      healthConditionName: json['lookup_value']?.toString() ?? '',
    );
  }
}
