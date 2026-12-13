class DailySalesFlockListModel {
  int? id;
  int? partyId;
  int? flockId;
  int? salesType;
  int? quantity;
  double? totalWeight;
  double? rate;
  double? totalRate;
  int? status;

  String? salesDate;
  String? customerName;

  String? flockNo;
  int? farmerId;
  int? farmId;
  String? farmerCode;
  String? farmerName;

  DailySalesFlockListModel({
    this.id,
    this.partyId,
    this.flockId,
    this.salesType,
    this.quantity,
    this.totalWeight,
    this.rate,
    this.totalRate,
    this.status,
    this.salesDate,
    this.customerName,
    this.flockNo,
    this.farmerId,
    this.farmId,
    this.farmerCode,
    this.farmerName,
  });

  factory DailySalesFlockListModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farmer = flock['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};

    return DailySalesFlockListModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      partyId: int.tryParse(json['party_id']?.toString() ?? ''),
      flockId: int.tryParse(json['flock_id']?.toString() ?? ''),
      salesType: int.tryParse(json['sales_type']?.toString() ?? ''),
      quantity: int.tryParse(json['quantity']?.toString() ?? ''),
      totalWeight: double.tryParse(json['total_weight']?.toString() ?? ''),
      rate: double.tryParse(json['rate']?.toString() ?? ''),
      totalRate: double.tryParse(json['total_rate']?.toString() ?? ''),
      status: int.tryParse(json['status']?.toString() ?? ''),

      salesDate: json['sales_date']?.toString() ?? '',
      customerName: json['customer_name']?.toString() ?? '',

      flockNo: flock['flock_no']?.toString() ?? '',
      farmerId: int.tryParse(flock['farmer_id']?.toString() ?? ''),
      farmId: int.tryParse(farmer['farm_id']?.toString() ?? ''),
      farmerCode: farmer['farmer_code']?.toString() ?? '',
      farmerName: farmInfo['farmer_name']?.toString() ?? '',
    );
  }
}
