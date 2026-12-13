import 'package:armanhatcheryltd/features/GC/data/models/feed%20issue/feed_lssue_list_view_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20receive/feed_receive_filter_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20receive/feed_receive_list_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/feed_receive/feed_receive_edit_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/feed_receive/feed_receive_entry_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/feed_receive/feed_receive_single_view_screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';

import 'package:get/get.dart';

import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class FeedReceiveListScreen extends StatefulWidget {
  const FeedReceiveListScreen({super.key});

  @override
  State<FeedReceiveListScreen> createState() => _FeedReceiveListScreenState();
}

class _FeedReceiveListScreenState extends State<FeedReceiveListScreen> {
  int? currentPage;
  int? lastPage;
  int? fromIndex; // API er "from"
  bool feedReceiveInProgress = false;

  // Shed info list
  final List<FeedReceiveListModel> feedReceiveList = [];

  final List<FeedReceiveFilterModel> feedReceiveFilerList = [];
  final List<FeedReceiveFilterModel> dropdownFeedReceiveList = [];
  FeedReceiveFilterModel? selectedFeedReceive;

  Future<void> _feedReceiveListApi({int page = 1, String? name}) async {
    if (feedReceiveInProgress) return;

    setState(() {
      feedReceiveInProgress = true;
    });

    String url = '${Urls.feedReceiveListUrl}?page=$page&agreement_type=gc';

    if (name != null) {
      url += '&cluster_id=$name';
    }

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: url,
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess && response.responseData['success'] == true) {
        final issueData = response.responseData['data'];
        final List data = response.responseData['data']['data'] ?? [];

        currentPage = issueData['current_page'];
        lastPage = issueData['last_page'];
        fromIndex = issueData['from'];

        setState(() {
          feedReceiveList.clear();

          feedReceiveList.addAll(
            data.map((json) => FeedReceiveListModel.fromJson(json)),
          );
        });

        for (Map<String, dynamic> Json
            in response.responseData['dropdowns']['clusters']) {
          final dearlerModelAll = FeedReceiveFilterModel.fromJson(Json);
          feedReceiveFilerList.add(dearlerModelAll);
        }

        if (name == null && dropdownFeedReceiveList.isEmpty) {
          dropdownFeedReceiveList.addAll(feedReceiveFilerList);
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
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          feedReceiveInProgress = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _feedReceiveListApi();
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
              "Feed Receive List",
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
            dropdownFeedReceiveList.clear();
            selectedFeedReceive = null;
            feedReceiveList.clear();
            await _feedReceiveListApi(page: currentPage ?? 1);
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  final res = await Get.to(() => FeedReceiveEntryScreen());

                  if (res == true) {
                    await _feedReceiveListApi();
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
                child: DropdownSearch<FeedReceiveFilterModel>(
                  items: dropdownFeedReceiveList,
                  itemAsString: (FeedReceiveFilterModel p) =>
                      p.clusterName.toString(),
                  selectedItem: selectedFeedReceive,
                  onChanged: (FeedReceiveFilterModel? pur) async {
                    setState(() {
                      selectedFeedReceive = pur;
                    });

                    await _feedReceiveListApi(name: pur!.id.toString());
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
                  validator: (FeedReceiveFilterModel? pur) =>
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
                      flex: 3,
                      child: Text(
                        "Receive Date",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 4,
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
                        "Qty",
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
                  visible: feedReceiveInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: feedReceiveList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = feedReceiveList[index];
                      final isApproved = item.status == 1;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            // Farm Name
                            Expanded(
                              flex: 1,
                              child: Text(
                                '${(fromIndex ?? 1) + index}',
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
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
                                formatDate(item.saleDate),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Cluster Name
                            Expanded(
                              flex: 4,
                              child: Text(
                                item.clusterName.toString(),
                                maxLines: 4,
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                item.issueItemsSumQuantity ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Status
                            Expanded(
                              flex: 2,
                              child: Container(
                                constraints: const BoxConstraints(minWidth: 62),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: isApproved
                                      ? Colors.green
                                      : Colors.blue,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  isApproved ? "Approved" : "Draft",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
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
                                  // View
                                  InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () {
                                      Get.to(
                                        () => FeedReceiveSingleViewScreen(
                                          feedReceiveID: item.id,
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

                                  // Edit
                                  if (item.status != 1)
                                    InkWell(
                                      borderRadius: BorderRadius.circular(6),
                                      onTap: () async {
                                        final res = await Get.to(
                                          () => FeedReceiveEditScreen(
                                            ReceiveId: item.id,
                                          ),
                                        );

                                        if (res == true && mounted) {
                                          await _feedReceiveListApi(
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
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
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
            onPressed: current > 1 && !feedReceiveInProgress
                ? () => _feedReceiveListApi(page: current - 1)
                : null,
            child: const Text('Previous', style: TextStyle(fontSize: 11)),
          ),

          // Page numbers
          for (int p = start; p <= end; p++)
            GestureDetector(
              onTap: p == current || feedReceiveInProgress
                  ? null
                  : () => _feedReceiveListApi(page: p),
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
            onPressed: current < last && !feedReceiveInProgress
                ? () => _feedReceiveListApi(page: current + 1)
                : null,
            child: const Text('Next', style: TextStyle(fontSize: 11)),
          ),
        ],
      ),
    );
  }
}

String formatDate(String? date) {
  if (date == null || date.isEmpty) return '';

  final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
  return DateFormat('dd-MM-yy').format(parsedDate);
}
