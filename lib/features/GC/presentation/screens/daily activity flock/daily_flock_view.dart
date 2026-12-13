import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/drop_dwon_dealer_farm_batch_filter_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/daily%20activity%20flock/daily_flock_entry_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/daily%20activity%20flock/daily_flock_single_view.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/daily%20activity%20flock/daily_flock_update_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/daily_activity_list_model.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class DailyFlockViewScreen extends StatefulWidget {
  const DailyFlockViewScreen({super.key});

  @override
  State<DailyFlockViewScreen> createState() => _DailyFlockViewScreenState();
}

class _DailyFlockViewScreenState extends State<DailyFlockViewScreen> {
  int? currentPage;
  int? lastPage;
  int? fromIndex; // API er "from"

  final TextEditingController searchController = TextEditingController();
  bool dailyActivityInProgress = false;
  final List<DailyActivityModel> _dailyactiviyList = [];
  // farm shed flock list api...
  final List<FlockFilterModel> _flockList = [];
  final List<FlockFilterModel> _dropdwonList = [];
  FlockFilterModel? selectedFlock;

  Future<void> _dailyActivityListApi({int page = 1, int? flockId}) async {
    if (dailyActivityInProgress) return;

    dailyActivityInProgress = true;
    setState(() {});
    _dailyactiviyList.clear();

    String url = "${Urls.dailyActivityListUrl}?page=$page";

    if (flockId != null) {
      url += "&flock_id=$flockId";
    }

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final datas = response.responseData['datas'];

      currentPage = datas['current_page'];
      lastPage = datas['last_page'];
      fromIndex = datas['from'];

      for (Map<String, dynamic> shedJson in datas['data']) {
        final Modelall = DailyActivityModel.fromJson(shedJson);
        _dailyactiviyList.add(Modelall);
      }

      for (Map<String, dynamic> shedJson
          in response.responseData['batch_dropdown']) {
        final Model = FlockFilterModel.fromJson(shedJson);
        _flockList.add(Model);
      }

      if (flockId == null && _dropdwonList.isEmpty) {
        _dropdwonList.addAll(_flockList);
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

  // Future<void> _farmshedlistApi() async {
  //   _flockList.clear();
  //   ApiResponse response = await NetworkCaller.getRequest(
  //     url: Urls.farmShedFlockListUrl,
  //     token: AuthController.accessToken,
  //   );

  //   if (response.isSuccess) {
  //     final flockData = response.responseData;
  //     for (Map<String, dynamic> flockJson in flockData['data']) {
  //       final flockModelall = FarmFlockShedListModel.fromJson(flockJson);
  //       _flockList.add(flockModelall);
  //     }
  //     setState(() {});
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         duration: const Duration(seconds: 2),
  //         backgroundColor: Colors.red,
  //         content: Center(
  //           child: Text(
  //             response.errorMessage,
  //             style: TextStyle(
  //               fontSize: 18,
  //               color: Colors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   }
  // }

  @override
  void initState() {
    super.initState();
    // _farmshedlistApi();
    _dailyActivityListApi();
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
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Daily Flock Activity",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 18,
              ),
            ),
            Text(
              "( Growing Charge )",
              style: TextStyle(
                color: Colors.redAccent,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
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
                  var res = await Get.to(() => DailyActivityEntryScreen());
                  if (res == true) {
                    await _dailyActivityListApi();
                  }
                  setState(() {});
                },
                child: Padding(
                  padding: EdgeInsets.only(
                    left:
                        MediaQuery.of(context).size.width *
                        0.6, // screen-er 50%
                  ),
                  child: Container(
                    height: 40,
                    width: 75,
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
                          "Add",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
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
                child: DropdownSearch<FlockFilterModel>(
                  items: _dropdwonList,
                  itemAsString: (FlockFilterModel p) => p.label.toString(),
                  selectedItem: selectedFlock,
                  onChanged: (FlockFilterModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
                    });
                    await _dailyActivityListApi(flockId: pur!.flockId);
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: "Search Dealer-Farm-Batch..",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Search Dealer-Farm-Batch...",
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
                  validator: (FlockFilterModel? pur) =>
                      pur == null ? "Please select a farm shed flock" : null,
                ),
              ),

              // DAILY FLOCK
              ///////////////////////////////////////////////////////////////////////////////////
              const SizedBox(height: 16),
              // Table Headers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Date",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Farm",

                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Age",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 2,
                      child: Text(
                        "Total birds",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Todays Dead",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Dead %",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Bird Stock",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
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
                          fontSize: 10,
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
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.shedNo.toString(),

                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Text(
                                item.ageDay.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.totalBird.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.todayDead.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.deadPercentage?.toStringAsFixed(2) ??
                                    "0.00",
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.birdStock.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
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
                                          page: currentPage ?? 1,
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

                                  const SizedBox(width: 2),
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
              // --- Pagination UI Controls ---
              _paginationBar(),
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
  Widget _paginationBar() {
    final current = currentPage;
    final last = lastPage;

    // data na ashle ba matro 1 page thakle bar dekhabe na
    if (current == null || last == null || last <= 1) {
      return const SizedBox();
    }

    // max 5 ta page number dekhabe (current page er kache gulo)
    int start = (current - 2).clamp(1, last);
    int end = (start + 4).clamp(1, last);
    start = (end - 4).clamp(1, last);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Previous button
          TextButton(
            onPressed: current > 1 && !dailyActivityInProgress
                ? () => _dailyActivityListApi(page: current - 1)
                : null,
            child: const Text('Previous', style: TextStyle(fontSize: 11)),
          ),

          // Page numbers
          for (int p = start; p <= end; p++)
            GestureDetector(
              onTap: p == current || dailyActivityInProgress
                  ? null
                  : () => _dailyActivityListApi(page: p),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: p == current ? Colors.blue : Colors.white,
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$p',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: p == current ? Colors.white : Colors.blue,
                  ),
                ),
              ),
            ),

          // Next button
          TextButton(
            onPressed: current < last && !dailyActivityInProgress
                ? () => _dailyActivityListApi(page: current + 1)
                : null,
            child: const Text('Next', style: TextStyle(fontSize: 11)),
          ),
        ],
      ),
    );
  }
}
