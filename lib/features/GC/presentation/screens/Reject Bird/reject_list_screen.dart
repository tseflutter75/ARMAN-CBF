import 'package:armanhatcheryltd/features/GC/data/models/reject%20bird/reject_bird_list_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/Reject%20Bird/reject_bird_entry_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/Reject%20Bird/reject_bird_single_view_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/Reject%20Bird/reject_bird_update_screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';

import 'package:get/get.dart';

import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class RejectBirdListScreen extends StatefulWidget {
  const RejectBirdListScreen({super.key});

  @override
  State<RejectBirdListScreen> createState() => _RejectBirdListScreenState();
}

class _RejectBirdListScreenState extends State<RejectBirdListScreen> {
  bool feedIssueInProgress = false;

  // Shed info list
  final List<RejectBirdListModel> rejectBirdList = [];
  final List<RejectBirdListModel> dropdownRejectBirdList = [];
  RejectBirdListModel? selectedRejectBird;

  Future<void> _rejectBirdListApi({int page = 1, String? name}) async {
    if (feedIssueInProgress) return;

    setState(() {
      feedIssueInProgress = true;
    });

    String url = '${Urls.rejectBirdListUrl}?page=$page';

    if (name != null) {
      url += '&search=$name';
    }

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: url,
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess && response.responseData['success'] == true) {
        final List data = response.responseData['data']['data'] ?? [];

        setState(() {
          rejectBirdList.clear();

          rejectBirdList.addAll(
            data.map((json) => RejectBirdListModel.fromJson(json)),
          );
        });

        if (name == null && dropdownRejectBirdList.isEmpty) {
          dropdownRejectBirdList.addAll(rejectBirdList);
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
          feedIssueInProgress = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _rejectBirdListApi();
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
              "Bird Reject List",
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
            dropdownRejectBirdList.clear();
            selectedRejectBird = null;
            rejectBirdList.clear();
            await _rejectBirdListApi();
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  final res = await Get.to(() => RejectBirdEntryScreen());

                  if (res == true) {
                    await _rejectBirdListApi();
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
                child: DropdownSearch<RejectBirdListModel>(
                  items: dropdownRejectBirdList,
                  itemAsString: (RejectBirdListModel p) =>
                      p.farmerName.toString(),
                  selectedItem: selectedRejectBird,
                  onChanged: (RejectBirdListModel? pur) async {
                    setState(() {
                      selectedRejectBird = pur;
                    });

                    await _rejectBirdListApi(name: pur!.farmerName.toString());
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
                  validator: (RejectBirdListModel? pur) =>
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
                        "Farm",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),

                    Expanded(
                      flex: 2,
                      child: Text(
                        "Batch",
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
                  visible: feedIssueInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: rejectBirdList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = rejectBirdList[index];
                      // final isApproved = item.status == 1;

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            // Farm Name
                            Expanded(
                              flex: 1,
                              child: Text(
                                '${index + 1}',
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
                              flex: 4,
                              child: Text(
                                item.farmerName.toString(),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Cluster Name
                            Expanded(
                              flex: 2,
                              child: Text(
                                item.farmerCode.toString(),
                                maxLines: 2,

                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                item.flockNo.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.qty.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Status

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
                                        () => RejectBirdSingleViewScreen(
                                          rejectId: item.id,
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
                                  // if (item.status != 1)
                                  InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () async {
                                      final res = await Get.to(
                                        () => RejectBirdUpdateScreen(
                                          rejectId: item.id,
                                        ),
                                      );

                                      if (res == true && mounted) {
                                        await _rejectBirdListApi();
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
            ],
          ),
        ),
      ),
    );
  }
}

String formatDate(String? date) {
  if (date == null || date.isEmpty) return '';

  final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
  return DateFormat('dd-MM-yy').format(parsedDate);
}
