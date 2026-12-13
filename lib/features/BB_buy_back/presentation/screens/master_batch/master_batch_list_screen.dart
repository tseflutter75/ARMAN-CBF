import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/master%20batch/master_batch_drop_dwon_filter_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/master%20batch/master_batch_list_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/master_batch/masater_batch_sinlge_view_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/master_batch/master_batch_add_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/master_batch/master_batch_update_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class MasterBatchListScreen extends StatefulWidget {
  const MasterBatchListScreen({super.key});

  @override
  State<MasterBatchListScreen> createState() => _MasterBatchListScreenState();
}

class _MasterBatchListScreenState extends State<MasterBatchListScreen> {
  bool batchInProgress = false;
  bool deleteMasterInProgress = false;

  int? currentPage;
  int? lastPage;
  int? fromIndex; // API er "from"

  // batch list
  final List<MasterBatchListModel> batchList = [];
  final List<MasterBatchDropdownFilterModel> MasterBatchList = [];
  final List<MasterBatchDropdownFilterModel> dropdownMasterBatchList = [];
  MasterBatchDropdownFilterModel? selectedMasterBatch;

  Future<void> _batchListApi({int page = 1, String? name}) async {
    batchInProgress = true;
    setState(() {});

    String url = '${Urls.masterBatchListUrl}?page=$page';

    if (name != null) {
      url += '&master_batch_id=$name';
    }

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );
    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final batchData = response.responseData['data'];

      batchList.clear();
      currentPage = batchData['current_page'];
      lastPage = batchData['last_page'];
      fromIndex = batchData['from'];

      for (Map<String, dynamic> batchJson in batchData['batches']['data']) {
        batchList.add(MasterBatchListModel.fromJson(batchJson));
      }

      for (Map<String, dynamic> batchJson
          in batchData['dealer_master_batch_filter']) {
        MasterBatchList.add(MasterBatchDropdownFilterModel.fromJson(batchJson));
      }

      if (name == null && dropdownMasterBatchList.isEmpty) {
        dropdownMasterBatchList.addAll(MasterBatchList);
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

    batchInProgress = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _batchListApi();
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
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: const Text(
          "Master Batch List",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: RefreshIndicator(
          onRefresh: () async {
            dropdownMasterBatchList.clear();
            selectedMasterBatch = null;
            await _batchListApi(page: currentPage ?? 1);
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  final res = await Get.to(() => MatchBatchAddScreen());
                  if (res == true) {
                    // notun batch add hole page 1 e jabe
                    await _batchListApi();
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
                child: DropdownSearch<MasterBatchDropdownFilterModel>(
                  items: dropdownMasterBatchList,
                  itemAsString: (MasterBatchDropdownFilterModel p) =>
                      p.label.toString(),
                  selectedItem: selectedMasterBatch,
                  onChanged: (MasterBatchDropdownFilterModel? pur) async {
                    setState(() {
                      selectedMasterBatch = pur;
                    });

                    await _batchListApi(name: pur!.masterBatchId.toString());
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: "Search Dealer...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Search Dealer...",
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
                  validator: (MasterBatchDropdownFilterModel? pur) =>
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
                        "SL",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 3,
                      child: Text(
                        "Dealer Name",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Open \nDate",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Batch No",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 1,
                      child: Text(
                        "DOC \nNo",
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

              // List
              Expanded(
                child: Visibility(
                  visible: batchInProgress == false,
                  replacement: const CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: batchList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = batchList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            // SL No
                            Expanded(
                              flex: 1,
                              child: Text(
                                '${(fromIndex ?? 1) + index}',
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Farm ID
                            Expanded(
                              flex: 3,
                              child: Text(
                                item.farmerName?.toString() ?? '',
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Open Date
                            Expanded(
                              flex: 2,
                              child: Text(
                                formatDate(item.openDate),
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Batch No
                            Expanded(
                              flex: 1,
                              child: Text(
                                item.batchNo?.toString() ?? '0',
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // DOC Qty
                            Expanded(
                              flex: 1,
                              child: Text(
                                item.noOfDoc?.toString() ?? '0',
                                maxLines: 3,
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
                                    item.status == 1 ? "Open" : "Close",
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
                              flex: 2,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () {
                                      Get.to(
                                        () => MasterBatchSingleViewScreen(
                                          ID: item.id,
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
                                      await Get.to(
                                        () => MatchBatchEditScreen(id: item.id),
                                      );

                                      if (mounted) {
                                        await _batchListApi(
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

                                  // const SizedBox(width: 5),

                                  // InkWell(
                                  //   borderRadius: BorderRadius.circular(6),
                                  //   onTap: () async {
                                  //     _masterDelete(item.id.toString());

                                  //     if (mounted) {
                                  //       await _batchListApi(
                                  //         page: currentPage ?? 1,
                                  //       );
                                  //     }
                                  //   },
                                  //   child: Container(
                                  //     padding: const EdgeInsets.all(5),
                                  //     decoration: BoxDecoration(
                                  //       color: Colors.deepPurple.withOpacity(
                                  //         0.08,
                                  //       ),
                                  //       borderRadius: BorderRadius.circular(6),
                                  //     ),
                                  //     child: const Icon(
                                  //       Icons.delete,
                                  //       color: Colors.red,
                                  //       size: 16,
                                  //     ),
                                  //   ),
                                  // ),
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

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    // "2025-01-01" ba "2025-01-01T00:00:00" duto format-i handle kore
    final parsedDate = DateTime.tryParse(date);
    if (parsedDate == null) return date;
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
            onPressed: current > 1 && !batchInProgress
                ? () => _batchListApi(page: current - 1)
                : null,
            child: const Text('Previous', style: TextStyle(fontSize: 11)),
          ),

          // Page numbers
          for (int p = start; p <= end; p++)
            GestureDetector(
              onTap: p == current || batchInProgress
                  ? null
                  : () => _batchListApi(page: p),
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
            onPressed: current < last && !batchInProgress
                ? () => _batchListApi(page: current + 1)
                : null,
            child: const Text('Next', style: TextStyle(fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Future<void> _masterDelete(String id) async {
    deleteMasterInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.deleteRequest(
      url: Urls.masterBatchDeleteApi(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData["success"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Color(0xFF00A8AA),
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

    deleteMasterInProgress = false;
    setState(() {});
  }
}
