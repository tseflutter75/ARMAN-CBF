class SalesFlockListModel {
  final int id;
  final int editButtonHide;
  final int companyId;
  final int flockId;
  final String partyType;
  final int partyId;
  final int salesType;
  final String salesDate;
  final int birdConditionId;
  final String birdCondtionName;
  final String customerName;

  final int totalLiveBirds;
  final int balancedBirds;
  final int totalSoldBirds;
  final int quantity;
  final double rate;
  final double totalWeight;
  final double totalRate;
  final double collectionAmount;
  final double dueAmount;
  final String? remarks;
  final int status;

  final String? farmerName;
  final String? farmerCode;
  final String? flockNo;

  SalesFlockListModel({
    required this.id,
    required this.editButtonHide,
    required this.companyId,
    required this.flockId,
    required this.partyType,
    required this.partyId,
    required this.salesType,
    required this.salesDate,
    required this.birdConditionId,
    required this.birdCondtionName,
    required this.customerName,

    required this.totalLiveBirds,
    required this.balancedBirds,
    required this.totalSoldBirds,
    required this.quantity,
    required this.rate,
    required this.totalWeight,
    required this.totalRate,
    required this.collectionAmount,
    required this.dueAmount,
    this.remarks,
    required this.status,

    this.farmerCode,
    this.farmerName,
    this.flockNo,
  });

  factory SalesFlockListModel.fromJson(Map<String, dynamic> json) {
    final birdCondition = json['lookup_value'] ?? {};
    final flock = json['flock'] ?? {};
    final party = json['party'] ?? {};
    final farmer = flock['farmer'] ?? {};
    final farmerInfo = farmer['farm_info'] ?? {};
    return SalesFlockListModel(
      id: json['id'] ?? 0,
      editButtonHide: flock['is_flock_closed'] ?? 0,
      companyId: json['company_id'] ?? 0,
      flockId: json['flock_id'] ?? 0,
      partyType: json['party_type'] ?? '',
      partyId: json['party_id'] ?? 0,
      salesType: json['sales_type'] ?? 0,
      salesDate: json['sales_date'] ?? '',
      birdConditionId: json['bird_condition_id'] ?? 0,
      birdCondtionName: birdCondition['lookup_value'] ?? "",
      customerName: party['party_name'] ?? '',
      totalLiveBirds: json['total_live_birds'] ?? 0,
      balancedBirds: json['balanced_birds'] ?? 0,
      totalSoldBirds: json['total_sold_birds'] ?? 0,
      quantity: json['quantity'] ?? 0,
      rate: (json['rate'] ?? 0).toDouble(),
      totalWeight: (json['total_weight'] ?? 0).toDouble(),
      totalRate: (json['total_rate'] ?? 0).toDouble(),
      collectionAmount: (json['collection_amount'] ?? 0).toDouble(),
      dueAmount: (json['due_amount'] ?? 0).toDouble(),
      remarks: json['remarks'], //
      status: json['status'] ?? 0,

      farmerCode: farmer['farmer_code'] ?? "",
      farmerName: farmerInfo['farmer_name'] ?? "",
      flockNo: flock['flock_no'] ?? "",
    );
  }
}
