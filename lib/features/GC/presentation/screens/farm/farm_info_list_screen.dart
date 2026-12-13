import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/farm/dealer_filter_list_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/farm/farm_info_list_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/farm/farm_info_edit_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/farm/firm_info_single_view_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/farm/farm_info_add_screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class FarmInfoListScreen extends StatefulWidget {
  const FarmInfoListScreen({super.key});

  @override
  State<FarmInfoListScreen> createState() => _FarmInfoListScreenState();
}

class _FarmInfoListScreenState extends State<FarmInfoListScreen> {
  int? currentPage;
  int? lastPage;
  int? fromIndex; // API er "from"

  bool farmInfoInProgress = false;

  // farm info list
  final List<FarmInfoListModel> farmList = [];

  final List<DealerFilterModel> dropdownFarmList = [];
  final List<DealerFilterModel> _FarmListFilter = [];
  DealerFilterModel? selectedDealer;

  Future<void> _farmListApi({int page = 1, String? name}) async {
    farmInfoInProgress = true;
    setState(() {});

    String url = '${Urls.farmInfoListUrl}?page=$page&agreement_type=gc';

    if (name != null) {
      url += '&farm_id=$name';
    }
    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (!mounted) return;
    if (response.isSuccess && response.responseData['success'] == true) {
      final flockData = response.responseData['data'];

      farmList.clear();
      currentPage = flockData['current_page'];
      lastPage = flockData['last_page'];
      fromIndex = flockData['from'];

      for (Map<String, dynamic> flockJson in flockData['data']) {
        final dearlerModelAll = FarmInfoListModel.fromJson(flockJson);
        farmList.add(dearlerModelAll);
      }

      for (Map<String, dynamic> flockJson
          in response.responseData['dropdown_data']) {
        final dearlerModelAll = DealerFilterModel.fromJson(flockJson);
        _FarmListFilter.add(dearlerModelAll);
      }

      if (name == null && dropdownFarmList.isEmpty) {
        dropdownFarmList.addAll(_FarmListFilter);
      }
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
    farmInfoInProgress = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _farmListApi();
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
              "Farm List",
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
            farmList.clear();
            selectedDealer = null;
            await _farmListApi(page: currentPage ?? 1);
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  final res = await Get.to(() => FarmAddScreen());
                  if (res == true) {
                    setState(() {
                      _farmListApi();
                    });
                  }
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

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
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
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: DropdownSearch<DealerFilterModel>(
                  items: dropdownFarmList,
                  itemAsString: (DealerFilterModel p) =>
                      p.farmerName.toString(),
                  selectedItem: selectedDealer,
                  onChanged: (DealerFilterModel? pur) async {
                    setState(() {
                      selectedDealer = pur;
                    });

                    await _farmListApi(name: pur!.id.toString());
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: "Search Farm...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Search Farm...",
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
                  validator: (DealerFilterModel? pur) =>
                      pur == null ? "Please select a farm" : null,
                ),
              ),

              const SizedBox(height: 16),

              // Table Headers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "#",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 3,
                      child: Text(
                        "Farm Code",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 3,
                      child: Text(
                        "Farm Name",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 3,
                      child: Text(
                        "Branch",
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
                      flex: 3,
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
                  visible: farmInfoInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: farmList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = farmList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                '${(fromIndex ?? 1) + index}',
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            // Farm Code
                            Expanded(
                              flex: 3,
                              child: Text(
                                item.farmerCode.toString(),
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 3,
                              child: Text(
                                item.farmerName.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            // District, City, Dealer
                            Expanded(
                              flex: 3,
                              child: Text(
                                item.clusterName.toString(),
                                maxLines: 3,
                                // overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Colors.black87,
                                ),
                              ),
                            ),

                            // Status
                            Expanded(
                              flex: 2,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.status == 1
                                        ? Colors.green.withOpacity(0.10)
                                        : Colors.red.withOpacity(0.10),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    item.status == 1 ? "Active" : "Inactive",
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                      color: item.status == 1
                                          ? Colors.green.shade700
                                          : Colors.red.shade700,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Action
                            Expanded(
                              flex: 3,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () async {
                                      await Get.to(
                                        () => FarmSingleViewScreen(
                                          farmID: item.id,
                                        ),
                                      );

                                      if (mounted) {
                                        await _farmListApi(
                                          page: currentPage ?? 1,
                                        );
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: Colors.blue.withOpacity(0.08),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Icon(
                                        Icons.visibility_outlined,
                                        color: Colors.blue,
                                        size: 16,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 5),

                                  InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () async {
                                      await Get.to(
                                        () => FarmEditScreen(farmId: item.id),
                                      );

                                      if (mounted) {
                                        // edit er pore sei page-i reload
                                        await _farmListApi(
                                          page: currentPage ?? 1,
                                        );
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                        color: Colors.deepPurple.withOpacity(
                                          0.08,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Icon(
                                        Icons.edit_outlined,
                                        color: Colors.deepPurple,
                                        size: 16,
                                      ),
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
              // Pagination bar: Expanded er BAHIRE, Column er shesh child
              _paginationBar(),
            ],
          ),
        ),
      ),
    );
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yy').format(parsedDate);
  }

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
            onPressed: current > 1 && !farmInfoInProgress
                ? () => _farmListApi(page: current - 1)
                : null,
            child: const Text('Previous', style: TextStyle(fontSize: 11)),
          ),

          // Page numbers
          for (int p = start; p <= end; p++)
            GestureDetector(
              onTap: p == current || farmInfoInProgress
                  ? null
                  : () => _farmListApi(page: p),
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
            onPressed: current < last && !farmInfoInProgress
                ? () => _farmListApi(page: current + 1)
                : null,
            child: const Text('Next', style: TextStyle(fontSize: 11)),
          ),
        ],
      ),
    );
  }
}
