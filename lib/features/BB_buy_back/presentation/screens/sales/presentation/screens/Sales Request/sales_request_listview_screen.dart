import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/daily%20activity%20flock/daily_flock_single_view.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/daily%20activity%20flock/daily_flock_update_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/daily%20activity%20flock/daily_activity_list_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/daily%20activity%20flock/farm_flock_shed_list.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/sales/presentation/screens/Sales%20Request/sales_request_screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class SalesRequestListViewScreen extends StatefulWidget {
  const SalesRequestListViewScreen({super.key});

  @override
  State<SalesRequestListViewScreen> createState() =>
      _SalesRequestListViewScreenState();
}

class _SalesRequestListViewScreenState
    extends State<SalesRequestListViewScreen> {
  int _currentPage = 1;
  int _lastPage = 1;
  int _totalItems = 0;

  final TextEditingController searchController = TextEditingController();
  bool dailyActivityInProgress = false;
  final List<DailyActivityModel> _dailyactiviyList = [];

  Future<void> _dailyActivityListApi({int page = 1, int? flockId}) async {
    if (dailyActivityInProgress) return;

    dailyActivityInProgress = true;
    _currentPage = page;
    setState(() {});

    String url = "${Urls.dailyActivityListUrl}?page=$page";
    if (flockId != null) {
      url += "&flock_id=$flockId";
    }

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final data = response.responseData;

      if (data['paginatedFlocks'] != null) {
        _currentPage = data['paginatedFlocks']['current_page'] ?? page;
        _lastPage = data['paginatedFlocks']['last_page'] ?? 1;
        _totalItems = data['paginatedFlocks']['total'] ?? 0;

        _dailyactiviyList.clear();
        if (data['paginatedFlocks']['data'] != null) {
          for (var flock in data['paginatedFlocks']['data']) {
            _dailyactiviyList.add(DailyActivityModel.fromJson(flock));
          }
        }
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Center(
              child: Text(
                response.errorMessage,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      }
    }

    if (mounted) {
      dailyActivityInProgress = false;
      setState(() {});
    }
  }

  // farm shed flock list api...
  final List<FarmFlockShedListModel> _flockList = [];
  FarmFlockShedListModel? selectedFlock;
  Future<void> _farmshedlistApi() async {
    _flockList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.farmShedFlockListUrl,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final flockData = response.responseData;
      for (Map<String, dynamic> flockJson in flockData['data']) {
        final flockModelall = FarmFlockShedListModel.fromJson(flockJson);
        _flockList.add(flockModelall);
      }
      setState(() {});
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Center(
            child: Text(
              response.errorMessage,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _farmshedlistApi();
    _dailyActivityListApi(page: _currentPage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: Text(
          "Sales Request List",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: RefreshIndicator(
          onRefresh: () async {
            _dailyactiviyList.clear();
            selectedFlock = null;
            await _dailyActivityListApi();
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  Get.to(() => SalesRequestScreen());
                },
                child: Container(
                  height: 40,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(
                          0.1,
                        ), // Soft shadow color
                        spreadRadius: 2, // How far the shadow spreads
                        blurRadius: 4, // How soft the shadow looks
                        offset: const Offset(
                          0,
                          4,
                        ), // Shifts shadow down (X, Y) to look raised
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(1.5),

                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child: Text(
                        "Sales Request",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // farm shed flock
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: DropdownSearch<FarmFlockShedListModel>(
                  items: _flockList,
                  itemAsString: (FarmFlockShedListModel p) =>
                      '${p.farmName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (FarmFlockShedListModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
                    });
                    await _dailyActivityListApi(flockId: pur!.id);
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: "Search Farm-Shed-Flock...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Search Farm-Shed-Flock...",
                      hintStyle: TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Colors.white,

                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),

                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  validator: (FarmFlockShedListModel? pur) =>
                      pur == null ? "Please select a farm shed flock" : null,
                ),
              ),

              // DAILY FLOCK
              ///////////////////////////////////////////////////////////////////////////////////
              const SizedBox(height: 16),
              // Table Headers
              // Table Headers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Dealer",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Farm-Shed-Flock",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Salable Birds",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Avg. Weight",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Total Weight",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "City",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Status",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Action",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 5,
                child: Divider(color: Colors.grey.shade400, thickness: 1),
              ),

              Expanded(
                child: Visibility(
                  visible: dailyActivityInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: _dailyactiviyList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = _dailyactiviyList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                formatDate(item.activityDate),
                                maxLines: 2,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.shedNo.toString(),
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.ageDay.toString(),
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.totalBird.toString(),
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.todayDead.toString(),
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.deadPercentage?.toStringAsFixed(2) ??
                                    "0.00",
                                // textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.birdStock.toString(),
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Get.to(
                                        () => DailyFlockActivitySingleView(
                                          id: item.id,
                                        ),
                                      );
                                    },
                                    child: const Icon(
                                      Icons.visibility,
                                      color: Colors.blue,
                                      size: 20,
                                    ),
                                  ),

                                  const SizedBox(width: 2),

                                  InkWell(
                                    onTap: () async {
                                      var res = await Get.to(
                                        () => DailyActivityUpdateScreen(
                                          id: item.id,
                                        ),
                                      );

                                      if (res == true) {
                                        await _dailyActivityListApi(
                                          page: _currentPage,
                                        );
                                      }

                                      setState(() {});
                                    },
                                    child: const Icon(
                                      Icons.edit,
                                      color: Colors.deepPurple,
                                      size: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              // // Table Headers
              // Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 20),
              //   child: Row(
              //     children: const [
              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "Dealer",
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "Farm Shed Flock",
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),

              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "Salable Birds",
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "Avg. Weight",
              //           // textAlign: TextAlign.center,
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         flex: 1,
              //         child: Text(
              //           "Total Weight",
              //           // textAlign: TextAlign.center,
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "City",
              //           // textAlign: TextAlign.center,
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "Status",
              //           // textAlign: TextAlign.center,
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //       Expanded(
              //         flex: 2,
              //         child: Text(
              //           "Action",
              //           textAlign: TextAlign.center,
              //           style: TextStyle(
              //             fontWeight: FontWeight.w600,
              //             fontSize: 9,
              //           ),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              // SizedBox(
              //   height: 5,
              //   child: Divider(color: Colors.grey.shade400, thickness: 1),
              // ),

              // Expanded(
              //   child: Visibility(
              //     visible: dailyActivityInProgress == false,
              //     replacement: CustomCircularProgressIndicator(),
              //     child: ListView.separated(
              //       itemCount: _dailyactiviyList.length,
              //       separatorBuilder: (_, __) => SizedBox(
              //         height: 5,
              //         child: Divider(color: Colors.grey.shade400, thickness: 1),
              //       ),

              //       itemBuilder: (context, index) {
              //         final item = _dailyactiviyList[index];

              //         return Padding(
              //           padding: const EdgeInsets.symmetric(horizontal: 20),
              //           child: Row(
              //             children: [
              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   formatDate(item.activityDate),
              //                   maxLines: 2,
              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   item.shedNo.toString(),

              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   item.ageDay.toString(),
              //                   // textAlign: TextAlign.center,
              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   item.totalBird.toString(),
              //                   // textAlign: TextAlign.center,
              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   item.todayDead.toString(),
              //                   // textAlign: TextAlign.center,
              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   item.deadPercentage?.toStringAsFixed(2) ??
              //                       "0.00",
              //                   textAlign: TextAlign.center,
              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Text(
              //                   item.birdStock.toString(),
              //                   // textAlign: TextAlign.center,
              //                   style: const TextStyle(fontSize: 9),
              //                 ),
              //               ),

              //               Expanded(
              //                 flex: 2,
              //                 child: Row(
              //                   mainAxisAlignment: MainAxisAlignment.center,
              //                   children: [
              //                     InkWell(
              //                       onTap: () {
              //                         Get.to(
              //                           () => DailyFlockActivitySingleView(
              //                             id: item.id,
              //                           ),
              //                         );
              //                       },
              //                       child: const Icon(
              //                         Icons.visibility,
              //                         color: Colors.blue,
              //                         size: 20,
              //                       ),
              //                     ),
              //                     const SizedBox(width: 2),

              //                     InkWell(
              //                       onTap: () async {
              //                         var res = await Get.to(
              //                           () => DailyActivityUpdateScreen(
              //                             id: item.id,
              //                           ),
              //                         );

              //                         if (res == true) {
              //                           await _dailyActivityListApi(
              //                             page: _currentPage,
              //                           );
              //                         }
              //                         setState(() {});
              //                       },
              //                       child: const Icon(
              //                         Icons.edit,
              //                         color: Colors.deepPurple,
              //                         size: 20,
              //                       ),
              //                     ),

              //                     const SizedBox(width: 2),
              //                   ],
              //                 ),
              //               ),
              //             ],
              //           ),
              //         );
              //       },
              //     ),
              //   ),
              // ),

              // --- Pagination UI Controls ---
              if (!dailyActivityInProgress && _totalItems > 0)
                _buildPaginationControls(),
            ],
          ),
        ),
      ),
    );
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('dd-MM-yy').format(parsedDate);
  }

  // Pagination Widget
  Widget _buildPaginationControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous Button
        IconButton(
          onPressed: _currentPage > 1
              ? () => _dailyActivityListApi(page: _currentPage - 1)
              : null,
          icon: const Icon(Icons.arrow_back_ios_new, size: 16),
          color: const Color(0xFF8F66DC),
        ),

        const SizedBox(width: 15),

        // Page Indicator
        Text(
          "$_currentPage / $_lastPage",
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 15),

        // Next Button
        IconButton(
          onPressed: _currentPage < _lastPage
              ? () => _dailyActivityListApi(page: _currentPage + 1)
              : null,
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
          color: const Color(0xFF8F66DC),
        ),
      ],
    );
  }
}
