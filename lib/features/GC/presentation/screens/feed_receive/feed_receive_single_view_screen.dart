import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20Receive/feed_Receive_single_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FeedReceiveSingleViewScreen extends StatefulWidget {
  final int? feedReceiveID;

  const FeedReceiveSingleViewScreen({super.key, required this.feedReceiveID});

  @override
  State<FeedReceiveSingleViewScreen> createState() =>
      _FeedReceiveSingleViewScreenState();
}

class _FeedReceiveSingleViewScreenState
    extends State<FeedReceiveSingleViewScreen> {
  bool dealerInProgress = true;

  FeedReceiveSingleViewModel? feedReceive;

  // Single View API
  Future<void> _feedReceiveSingleViewApi(String id) async {
    dealerInProgress = true;
    setState(() {});

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: Urls.feedReceiveSingleViewShow(id),
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess && response.responseData['success'] == true) {
        final data = response.responseData['data'];

        feedReceive = FeedReceiveSingleViewModel.fromJson(data);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Text(response.errorMessage),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong: $e'),
        ),
      );
    } finally {
      if (mounted) {
        dealerInProgress = false;
        setState(() {});
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _feedReceiveSingleViewApi(widget.feedReceiveID.toString());
  }

  // Date Format
  String getDate(String? date) {
    if (date == null || date.isEmpty) return 'N/A';

    try {
      return DateFormat('dd-MM-yyyy').format(DateTime.parse(date));
    } catch (e) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Feed Receive Details",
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
        child: dealerInProgress
            ? const Center(child: CircularProgressIndicator())
            : feedReceive == null
            ? const Center(child: Text("Feed Receive information not found"))
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Basic Information
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        children: [
                          _infoField("Dealer", feedReceive!.cluster),
                          _infoField(
                            "Master Batch",
                            "${feedReceive!.masterBatchName}"
                                "(${feedReceive!.masterBatchNo})",
                          ),

                          _infoField(
                            "Feed Receive Date",
                            getDate(feedReceive!.saleDate),
                          ),

                          _infoField("Remarks", feedReceive!.remarks),

                          const SizedBox(height: 20),

                          // Dealer
                          Row(
                            children: [
                              Expanded(
                                child: _detailText(
                                  "City",
                                  feedReceive!.cluster,
                                ),
                              ),
                              Text(""),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              Expanded(
                                child: _detailText("Zone", feedReceive!.region),
                              ),
                              Expanded(
                                child: _detailText(
                                  "District",
                                  feedReceive!.branch,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Feed Receive Details Title
                    Row(
                      children: [
                        const Text(
                          "Feed Receive Details",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        CircleAvatar(
                          radius: 11,
                          backgroundColor: Colors.green.shade100,
                          child: Text(
                            feedReceive!.items.length.toString(),
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Item List
                    if (feedReceive!.items.isEmpty)
                      const Center(child: Text("No items found"))
                    else
                      ...feedReceive!.items.map((item) => _feedItemCard(item)),
                  ],
                ),
              ),
      ),
    );
  }

  // Read Only TextField
  Widget _infoField(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: (value == null || value.isEmpty) ? "N/A" : value,
        readOnly: true,
        maxLines: 1,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Color(0xFFEEF3F6),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }

  // Dealer / District / City
  Widget _detailText(String label, String? value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.deepPurple,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value == null || value.isEmpty ? "N/A" : value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // Feed Item Card
  Widget _feedItemCard(FeedReceiveItemModel item) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.itemName?.isNotEmpty == true ? item.itemName! : "N/A",
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          // Row(
          //   children: [
          //     Expanded(
          //       child: Text(
          //         "Code (${item.itemCode ?? 'N/A'})",
          //         style: const TextStyle(fontSize: 12),
          //       ),
          //     ),
          //     Expanded(
          //       child: Text(
          //         "Group (${item.groupName ?? 'N/A'})",
          //         style: const TextStyle(fontSize: 12),
          //       ),
          //     ),
          //   ],
          // ),

          // Row(
          //   children: [
          //     // Expanded(
          //     //   child: Text(
          //     //     "Brand: ${item.brandName ?? 'N/A'}",
          //     //     style: const TextStyle(fontSize: 12, color: Colors.grey),
          //     //   ),
          //     // ),
          //     Container(
          //       padding: const EdgeInsets.symmetric(
          //         horizontal: 12,
          //         vertical: 6,
          //       ),
          //       decoration: BoxDecoration(
          //         color: Colors.green.shade50,
          //         borderRadius: BorderRadius.circular(20),
          //       ),
          //       child: Text(
          //         "Feed",
          //         style: TextStyle(
          //           fontSize: 12,
          //           color: Colors.green.shade800,
          //           fontWeight: FontWeight.w600,
          //         ),
          //       ),
          //     ),
          //   ],
          // ),
          const SizedBox(height: 12),

          TextFormField(
            initialValue: item.quantity ?? '0',
            readOnly: true,
            decoration: InputDecoration(
              hintText: "Quantity (Bag)",
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
