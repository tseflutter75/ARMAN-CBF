// class FeedReturnSingleViewModel {
//   int? id;
//   String? memoNo;
//   String? farmerName;
//   String? farmerCode;
//   String? flockNo;
//   String? saleDate;
//   String? remarks;
//   String? dealerName;
//   String? district;
//   String? city;

//   List<FeedReturnItemModel> items;

//   FeedReturnSingleViewModel({
//     this.id,
//     this.memoNo,
//     this.farmerName,
//     this.farmerCode,
//     this.flockNo,
//     this.saleDate,
//     this.remarks,
//     this.dealerName,
//     this.district,
//     this.city,
//     this.items = const [],
//   });

//   factory FeedReturnSingleViewModel.fromJson(Map<String, dynamic> json) {
//     final flock = json['flock'] ?? {};
//     final farmer = flock['farmer'] ?? {};
//     final farmInfo = farmer['farm_info'] ?? {};
//     final region = farmer['region'] ?? {};
//     final branch = farmer['branch'] ?? {};

//     return FeedReturnSingleViewModel(
//       id: int.tryParse(json['id']?.toString() ?? ''),
//       memoNo: json['memo_no']?.toString() ?? '',

//       farmerName: farmInfo['farmer_name']?.toString() ?? '',
//       farmerCode: farmer['farmer_code']?.toString() ?? '',
//       flockNo: flock['flock_no']?.toString() ?? '',

//       saleDate: json['sale_date']?.toString() ?? '',
//       remarks: json['remarks']?.toString() ?? '',

//       dealerName: farmInfo['farmer_name']?.toString() ?? '',
//       district: region['region_name']?.toString() ?? '',
//       city: branch['branch_name']?.toString() ?? '',

//       items: (json['items'] as List? ?? [])
//           .map(
//             (e) => FeedReturnItemModel.fromJson(Map<String, dynamic>.from(e)),
//           )
//           .toList(),
//     );
//   }
// }

// class FeedReturnItemModel {
//   int? id;
//   String? itemName;
//   String? itemCode;
//   String? groupName;
//   String? brandName;
//   String? quantity;

//   FeedReturnItemModel({
//     this.id,
//     this.itemName,
//     this.itemCode,
//     this.groupName,
//     this.brandName,
//     this.quantity,
//   });

//   factory FeedReturnItemModel.fromJson(Map<String, dynamic> json) {
//     final item = json['item'] ?? {};
//     final group = item['group'] ?? {};
//     final brand = item['brand'] ?? {};

//     return FeedReturnItemModel(
//       id: int.tryParse(json['id']?.toString() ?? ''),
//       itemName: item['item_name']?.toString() ?? '',
//       itemCode: item['item_code']?.toString() ?? '',
//       groupName: group['group_name']?.toString() ?? '',
//       brandName: brand['brand_name']?.toString() ?? '',
//       quantity: json['quantity']?.toString() ?? '',
//     );
//   }
// }

class FeedReturnSingleViewModel {
  int? id;
  String? memoNo;
  String? farmerName;
  String? farmerCode;
  String? flockNo;
  String? saleDate;
  String? remarks;
  String? dealerName;
  String? district;
  String? city;

  List<FeedReturnItemModel> items;

  FeedReturnSingleViewModel({
    this.id,
    this.memoNo,
    this.farmerName,
    this.farmerCode,
    this.flockNo,
    this.saleDate,
    this.remarks,
    this.dealerName,
    this.district,
    this.city,
    this.items = const [],
  });

  factory FeedReturnSingleViewModel.fromJson(Map<String, dynamic> json) {
    final flock = json['flock'] ?? {};
    final farmer = flock['farmer'] ?? {};
    final farmInfo = farmer['farm_info'] ?? {};
    final region = farmer['region'] ?? {};
    final branch = farmer['branch'] ?? {};

    return FeedReturnSingleViewModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      memoNo: json['memo_no']?.toString() ?? '',

      farmerName: farmInfo['farmer_name']?.toString() ?? '',
      farmerCode: farmer['farmer_code']?.toString() ?? '',
      flockNo: flock['flock_no']?.toString() ?? '',

      saleDate: json['sale_date']?.toString() ?? '',
      remarks: json['remarks']?.toString() ?? '',

      dealerName: farmInfo['farmer_name']?.toString() ?? '',
      district: region['region_name']?.toString() ?? '',
      city: branch['branch_name']?.toString() ?? '',

      items: (json['items'] as List? ?? [])
          .map(
            (e) => FeedReturnItemModel.fromJson(Map<String, dynamic>.from(e)),
          )
          .toList(),
    );
  }
}

class FeedReturnItemModel {
  int? id;
  String? itemName;
  String? itemCode;
  String? groupName;
  String? brandName;
  String? quantity;

  FeedReturnItemModel({
    this.id,
    this.itemName,
    this.itemCode,
    this.groupName,
    this.brandName,
    this.quantity,
  });

  factory FeedReturnItemModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] ?? {};
    final group = item['group'] ?? {};
    final brand = item['brand'] ?? {};

    return FeedReturnItemModel(
      id: int.tryParse(json['id']?.toString() ?? ''),
      itemName: item['item_name']?.toString() ?? '',
      itemCode: item['item_code']?.toString() ?? '',
      groupName: group['group_name']?.toString() ?? '',
      brandName: brand['brand_name']?.toString() ?? '',
      quantity: json['quantity']?.toString() ?? '',
    );
  }
}
