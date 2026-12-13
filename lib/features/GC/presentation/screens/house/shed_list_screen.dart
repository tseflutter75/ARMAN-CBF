import 'package:armanhatcheryltd/features/GC/data/models/shed%20info/shed_filter_list_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/shed%20info/shed_info_list_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/house/shed_add_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/house/shed_edit_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/house/shed_single_view_screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';

import 'package:get/get.dart';

import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class ShedListScreen extends StatefulWidget {
  const ShedListScreen({super.key});

  @override
  State<ShedListScreen> createState() => _ShedListScreenState();
}

class _ShedListScreenState extends State<ShedListScreen> {
  int? currentPage;
  int? lastPage;
  int? fromIndex; // API er "from"
  bool shedInProgress = false;

  // Shed info list
  final List<ShedInfoListModel> shedList = [];
  final List<ShedFilterListModel> dropdownFarmList = [];
  final List<ShedFilterListModel> shedFilerList = [];
  ShedFilterListModel? selectedShed;
  Future<void> _shedListApi({int page = 1, String? name}) async {
    shedInProgress = true;
    setState(() {});
    shedList.clear();

    String url = '${Urls.shedInfoListUrl}?page=$page&agreement_type=gc';

    if (name != null) {
      url += '&farm_id=$name';
    }

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData['data'];

      currentPage = data['current_page'];
      lastPage = data['last_page'];
      fromIndex = data['from'];

      for (Map<String, dynamic> shedJson in data['data']) {
        final shedModel = ShedInfoListModel.fromJson(shedJson);
        shedList.add(shedModel);
      }

      for (Map<String, dynamic> shedJson
          in response.responseData['dropdown_data']) {
        final shedModel = ShedFilterListModel.fromJson(shedJson);
        shedFilerList.add(shedModel);
      }

      if (name == null && dropdownFarmList.isEmpty) {
        dropdownFarmList.addAll(shedFilerList);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Center(
            child: Text(
              response.errorMessage,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    shedInProgress = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _shedListApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "House List",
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
            dropdownFarmList.clear();
            shedList.clear();
            selectedShed = null;
            await _shedListApi(page: currentPage ?? 1);
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  final res = await Get.to(() => ShedAddScreen());

                  if (res == true) {
                    await _shedListApi();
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
                          color: Colors.black.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(1.5),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Center(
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
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: DropdownSearch<ShedFilterListModel>(
                  items: dropdownFarmList,
                  itemAsString: (ShedFilterListModel p) =>
                      p.dealerName.toString(),
                  selectedItem: selectedShed,
                  onChanged: (ShedFilterListModel? pur) async {
                    setState(() {
                      selectedShed = pur;
                    });

                    await _shedListApi(name: pur!.farmId.toString());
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
                  validator: (ShedFilterListModel? pur) =>
                      pur == null ? "Please select a dealer" : null,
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
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Text(
                        "Farm",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        "House Name",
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
                  visible: shedInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: shedList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = shedList[index];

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
                            // Farm Name
                            Expanded(
                              flex: 4,
                              child: Text(
                                item.farmerName ?? '',
                                maxLines: 3,

                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            // Shed Code
                            Expanded(
                              flex: 3,
                              child: Text(
                                item.farmerCode ?? '',
                                style: const TextStyle(fontSize: 9),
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
                                    onTap: () {
                                      Get.to(
                                        () => ShedSingleViewScreen(
                                          shedID: item.id,
                                        ),
                                      );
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
                                      final res = await Get.to(
                                        () => ShedEditScreen(shedId: item.id),
                                      );

                                      if (res == true && mounted) {
                                        await _shedListApi(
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
              _paginationBar(),
            ],
          ),
        ),
      ),
    );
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
            onPressed: current > 1 && !shedInProgress
                ? () => _shedListApi(page: current - 1)
                : null,
            child: const Text('Previous', style: TextStyle(fontSize: 11)),
          ),

          // Page numbers
          for (int p = start; p <= end; p++)
            GestureDetector(
              onTap: p == current || shedInProgress
                  ? null
                  : () => _shedListApi(page: p),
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
            onPressed: current < last && !shedInProgress
                ? () => _shedListApi(page: current + 1)
                : null,
            child: const Text('Next', style: TextStyle(fontSize: 11)),
          ),
        ],
      ),
    );
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yy').format(parsedDate);
  }
}
