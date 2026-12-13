// import 'package:armanhatcheryltd/app/urls.dart';
// import 'package:armanhatcheryltd/core/services/network_caller.dart';
// import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
// import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
// import 'package:armanhatcheryltd/features/CBF/data/models/daily%20activity%20flock/farm_flock_shed_list.dart';
// import 'package:armanhatcheryltd/features/sales/data/sales_flock_list_model.dart';
// import 'package:armanhatcheryltd/features/sales/presentation/screens/bid_request_screen.dart';
// import 'package:armanhatcheryltd/features/sales/presentation/screens/flock_sales_singleview_screen.dart';
// import 'package:armanhatcheryltd/features/sales/presentation/screens/flock_sales_update_screen.dart';
// import 'package:dropdown_search/dropdown_search.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';

// class BidRequestListScreen extends StatefulWidget {
//   const BidRequestListScreen({super.key});

//   @override
//   State<BidRequestListScreen> createState() => _BidRequestListScreenState();
// }

// class _BidRequestListScreenState extends State<BidRequestListScreen> {
//   int _currentPage = 1;
//   int _lastPage = 1;
//   int _totalItems = 0;

//   bool? perList;
//   bool? perEntry;
//   bool? perView;
//   bool? perEdit;
//   bool? perDelete;

//   final TextEditingController searchController = TextEditingController();
//   bool saleFlockListInProgress = false;

//   final List<SalesFlockListModel> _flockSalesList = [];
//   SalesFlockListModel? selectedSalesFlock;
//   final List<FarmFlockShedListModel> _flockList = [];
//   FarmFlockShedListModel? selectedFlock;

//   Future<void> _getflockSalesApi({int page = 1, int? flockId}) async {
//     _flockList.clear();

//     saleFlockListInProgress = true;
//     _currentPage = page;
//     setState(() {});

//     String url = "${Urls.salesFlockListUrl}?page=$page";
//     if (flockId != null) {
//       url += "&flock_id=$flockId";
//     }

//     ApiResponse response = await NetworkCaller.getRequest(
//       url: url,
//       token: AuthController.accessToken,
//     );

//     if (response.isSuccess) {
//       final responseData = response.responseData;

//       for (Map<String, dynamic> flockJson in responseData['filterList']) {
//         final flockModelall = FarmFlockShedListModel.fromJson(flockJson);
//         _flockList.add(flockModelall);
//       }

//       perList = responseData['permission']['listData'];
//       perEntry = responseData['permission']['create'];
//       perView = responseData['permission']['show'];
//       perEdit = responseData['permission']['edit'];
//       perDelete = responseData['permission']['delete'];

//       if (responseData['data'] != null) {
//         final paginationData = responseData['data'];
//         _currentPage = paginationData['current_page'] ?? page;
//         _lastPage = paginationData['last_page'] ?? 1;
//         _totalItems = paginationData['total'] ?? 0;

//         _flockSalesList.clear();

//         if (paginationData['data'] != null) {
//           for (var saleJson in paginationData['data']) {
//             _flockSalesList.add(SalesFlockListModel.fromJson(saleJson));
//           }
//         }
//       }
//     } else {
//       // ignore: use_build_context_synchronously
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           duration: const Duration(seconds: 2),
//           backgroundColor: Colors.red,
//           content: Center(
//             child: Text(
//               response.errorMessage,
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//         ),
//       );
//     }
//     if (mounted) {
//       saleFlockListInProgress = false;
//       setState(() {});
//     }
//   }

//   // farm shed flock list api...
//   // final List<FarmFlockShedListModel> _flockList = [];
//   // FarmFlockShedListModel? selectedFlock;
//   // Future<void> _farmshedlistApi() async {
//   //   _flockList.clear();
//   //   ApiResponse response = await NetworkCaller.getRequest(
//   //     url: Urls.farmShedFlockListUrl,
//   //     token: AuthController.accessToken,
//   //   );

//   //   if (response.isSuccess) {
//   //     final flockData = response.responseData;
//   //     for (Map<String, dynamic> flockJson in flockData['data']) {
//   //       final flockModelall = FarmFlockShedListModel.fromJson(flockJson);
//   //       _flockList.add(flockModelall);
//   //     }
//   //     setState(() {});
//   //   } else {
//   //     ScaffoldMessenger.of(context).showSnackBar(
//   //       SnackBar(
//   //         duration: const Duration(seconds: 2),
//   //         backgroundColor: Colors.red,
//   //         content: Center(
//   //           child: Text(
//   //             response.errorMessage,
//   //             style: TextStyle(
//   //               fontSize: 18,
//   //               color: Colors.white,
//   //               fontWeight: FontWeight.bold,
//   //             ),
//   //           ),
//   //         ),
//   //       ),
//   //     );
//   //   }
//   // }

//   @override
//   void initState() {
//     super.initState();
//     _getflockSalesApi(page: _currentPage);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBodyBehindAppBar: true,
//       appBar: AppBar(
//         leading: IconButton(
//           onPressed: () {
//             Get.back();
//           },
//           icon: Icon(Icons.arrow_back, color: Colors.black),
//         ),
//         centerTitle: true,
//         title: Text(
//           "Bid Request List",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
//         ),
//       ),
//       body: ScreenBackground(
//         child: RefreshIndicator(
//           onRefresh: () async {
//             _flockSalesList.clear();
//             selectedFlock = null;
//             await _getflockSalesApi();
//           },
//           child: Column(
//             children: [
//               if (perEntry == true)
//                 GestureDetector(
//                   onTap: () async {
//                     Get.to(() => BidRequestScreen());
//                   },

//                   child: Container(
//                     height: 40,
//                     width: 120,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withOpacity(
//                             0.1,
//                           ), // Soft shadow color
//                           spreadRadius: 2, // How far the shadow spreads
//                           blurRadius: 4, // How soft the shadow looks
//                           offset: const Offset(
//                             0,
//                             4,
//                           ), // Shifts shadow down (X, Y) to look raised
//                         ),
//                       ],
//                     ),
//                     padding: const EdgeInsets.all(1.5),

//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(11),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "Add Bid",
//                           style: TextStyle(
//                             fontSize: 12,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               const SizedBox(height: 12),

//               // farm shed flock
//               Padding(
//                 padding: const EdgeInsets.only(left: 12, right: 12),
//                 child: DropdownSearch<FarmFlockShedListModel>(
//                   items: _flockList,
//                   itemAsString: (FarmFlockShedListModel p) =>
//                       '${p.farmName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
//                   selectedItem: selectedFlock,
//                   onChanged: (FarmFlockShedListModel? pur) async {
//                     setState(() {
//                       selectedFlock = pur;
//                     });
//                     await _getflockSalesApi(flockId: pur!.id);
//                   },
//                   popupProps: PopupProps.menu(
//                     showSearchBox: true,
//                     searchFieldProps: TextFieldProps(
//                       decoration: InputDecoration(
//                         prefixIcon: const Icon(Icons.search),
//                         hintText: "Search Farm-Shed-Flock...",
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),

//                     showSelectedItems: false,
//                   ),
//                   dropdownDecoratorProps: DropDownDecoratorProps(
//                     dropdownSearchDecoration: InputDecoration(
//                       hintText: "Search Farm-Shed-Flock...",
//                       hintStyle: TextStyle(color: Colors.grey),
//                       filled: true,
//                       fillColor: Colors.white,

//                       contentPadding: EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 10,
//                       ),

//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                         borderSide: BorderSide(
//                           color: Colors.grey.shade300,
//                           width: 1.0,
//                         ),
//                       ),

//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                         borderSide: BorderSide(
//                           color: Colors.grey.shade300,
//                           width: 1.0,
//                         ),
//                       ),

//                       disabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                         borderSide: BorderSide(
//                           color: Colors.grey.shade300,
//                           width: 1.0,
//                         ),
//                       ),

//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                   ),
//                   validator: (FarmFlockShedListModel? pur) =>
//                       pur == null ? "Please select a farm shed flock" : null,
//                 ),
//               ),

//               ///////////////////////////////////////////////////////////////////////////////////
//               const SizedBox(height: 16),
//               // Table Headers
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20),
//                 child: Row(
//                   children: const [
//                     Expanded(
//                       flex: 2,
//                       child: Text(
//                         "Bid date",
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 2,
//                       child: Text(
//                         "Farm Shed Flock",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 2,
//                       child: Text(
//                         "Salable \nBirds",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 1,
//                       child: Text(
//                         "Last Date",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       flex: 2,
//                       child: Text(
//                         "Last \nTime",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),

//                     Expanded(
//                       flex: 2,
//                       child: Text(
//                         "Action",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: 5,
//                 child: Divider(color: Colors.grey.shade400, thickness: 1),
//               ),

//               // Attendance List leave history
//               if (perList == true)
//                 Expanded(
//                   child: Visibility(
//                     visible: saleFlockListInProgress == false,
//                     replacement: CustomCircularProgressIndicator(),
//                     child: ListView.separated(
//                       itemCount: _flockSalesList.length,
//                       separatorBuilder: (_, __) => SizedBox(
//                         height: 5,
//                         child: Divider(
//                           color: Colors.grey.shade400,
//                           thickness: 1,
//                         ),
//                       ),
//                       itemBuilder: (context, index) {
//                         final item = _flockSalesList[index];

//                         return Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 20),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 flex: 2,
//                                 child: Text(
//                                   item.salesDate.toString(),
//                                   maxLines: 2,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               Expanded(
//                                 flex: 2,
//                                 child: Text(
//                                   item.quantity.toString(),
//                                   textAlign: TextAlign.center,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               Expanded(
//                                 flex: 1,
//                                 child: Text(
//                                   item.totalWeight.toDouble().toStringAsFixed(
//                                     2,
//                                   ),
//                                   textAlign: TextAlign.center,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               Expanded(
//                                 flex: 2,
//                                 child: Text(
//                                   item.rate.toDouble().toStringAsFixed(2),
//                                   textAlign: TextAlign.center,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               Expanded(
//                                 flex: 2,
//                                 child: Text(
//                                   item.totalRate.toString(),
//                                   textAlign: TextAlign.center,
//                                   style: const TextStyle(fontSize: 10),
//                                 ),
//                               ),

//                               Expanded(
//                                 flex: 2,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     if (perView == true)
//                                       InkWell(
//                                         onTap: () {
//                                           Get.to(
//                                             () => SalesFlockSingleView(
//                                               flockId: item.id,
//                                             ),
//                                           );
//                                         },
//                                         child: const Icon(
//                                           Icons.visibility,
//                                           color: Colors.blue,
//                                           size: 20,
//                                         ),
//                                       ),
//                                     const SizedBox(width: 2),

//                                     if (perEdit == true)
//                                       InkWell(
//                                         onTap: () async {
//                                           var res = await Get.to(
//                                             () => FlockSalesUpdateScreen(
//                                               item: item,
//                                             ),
//                                           );
//                                           if (res == true) {
//                                             await _getflockSalesApi(
//                                               page: _currentPage,
//                                             );
//                                           }
//                                           setState(() {});
//                                         },
//                                         child: const Icon(
//                                           Icons.edit,
//                                           color: Colors.deepPurple,
//                                           size: 20,
//                                         ),
//                                       ),

//                                     const SizedBox(width: 2),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               // --- Pagination UI Controls ---
//               if (!saleFlockListInProgress &&
//                   _totalItems > 0 &&
//                   perList == true)
//                 _buildPaginationControls(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Pagination Widget
//   Widget _buildPaginationControls() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 12.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // Previous Button
//           IconButton(
//             onPressed: _currentPage > 1
//                 ? () => _getflockSalesApi(page: _currentPage - 1)
//                 : null,
//             icon: const Icon(Icons.arrow_back_ios_new, size: 16),
//             color: const Color(0xFF8F66DC),
//           ),

//           const SizedBox(width: 15),

//           // Page Indicator
//           Text(
//             "$_currentPage / $_lastPage",
//             style: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//               color: Colors.black87,
//             ),
//           ),

//           const SizedBox(width: 15),

//           // Next Button
//           IconButton(
//             onPressed: _currentPage < _lastPage
//                 ? () => _getflockSalesApi(page: _currentPage + 1)
//                 : null,
//             icon: const Icon(Icons.arrow_forward_ios, size: 16),
//             color: const Color(0xFF8F66DC),
//           ),
//         ],
//       ),
//     );
//   }
// }
