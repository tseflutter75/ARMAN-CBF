import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/master%20batch/master_view_single_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MasterBatchSingleViewScreen extends StatefulWidget {
  final int? ID;

  const MasterBatchSingleViewScreen({super.key, required this.ID});

  @override
  State<MasterBatchSingleViewScreen> createState() =>
      _MasterBatchSingleViewScreenState();
}

class _MasterBatchSingleViewScreenState
    extends State<MasterBatchSingleViewScreen> {
  bool dealerInProgress = true;

  MasterBatchSingleViewModel? batch;

  Future<void> _batchSingleViewApi(String id) async {
    dealerInProgress = true;
    setState(() {});

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: Urls.masterBatchSingleViewApi(id),
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess && response.responseData['success'] == true) {
        final data = response.responseData['data']['masterBatch'];

        batch = MasterBatchSingleViewModel.fromJson(data);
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
      debugPrint('Batch Single View Error: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Something went wrong: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          dealerInProgress = false;
        });
      }
    }
  }

  ////////////////

  @override
  void initState() {
    super.initState();
    _batchSingleViewApi(widget.ID.toString());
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
        title: const Text(
          "Master Batch Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: ScreenBackground(
        child: dealerInProgress
            ? const Center(child: CircularProgressIndicator())
            : batch == null
            ? const Center(child: Text("Master Batch information not found"))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Batch Information
                    _infoField("Batch Open Date", formatDate(batch!.openDate)),

                    // Farmer Information
                    _infoField("Dealer Name", batch!.farmerName),

                    _infoField("Agreement Type", batch!.docType),

                    _infoField("Batch No", batch!.batchNo),
                    _infoField("No Of Doc", batch!.noOfDoc.toString()),

                    _infoField("Status", batch!.status == 1 ? "Open" : "Close"),
                    if (batch!.status == 0)
                      _infoField(
                        "Flock Close Date",
                        formatDate(batch!.closeDate),
                      ),

                    LayoutBuilder(
                      builder: (context, constraints) {
                        final fieldWidth = (constraints.maxWidth - 30) / 2;

                        return Wrap(
                          spacing: 20,
                          runSpacing: 10,
                          children: [
                            const Text(
                              "Agreement                                      ",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Feed Cost",
                                batch!.feedCost?.toString(),
                              ),
                            ),
                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "DOC Price",
                                batch!.docPrice?.toString(),
                              ),
                            ),
                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Buy Back Price",
                                batch!.buyBackPrice?.toString(),
                              ),
                            ),

                            SizedBox(width: fieldWidth, child: Text("")),

                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Market Price From",
                                batch!.fromRate?.toString(),
                              ),
                            ),
                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Market Price To",
                                batch!.toRate?.toString(),
                              ),
                            ),
                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Farmer Will Get",
                                batch!.farmerWillGet?.toString(),
                              ),
                            ),
                            SizedBox(width: fieldWidth, child: Text("")),

                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Profit Percentage From",
                                batch!.fromProfit?.toString(),
                              ),
                            ),
                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Profit Percentage To",
                                batch!.toProfit?.toString(),
                              ),
                            ),
                            SizedBox(
                              width: fieldWidth,
                              child: _infoField(
                                "Farmer Will Get Percentage",
                                batch!.farmerProfitPer?.toString(),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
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

  // String formatDateDOC(String? date) {
  //   if (date == null || date.isEmpty) return '';

  //   final parsedDate = DateTime.parse(date).toLocal();

  //   return DateFormat('dd-MM-yyyy hh:mm a').format(parsedDate);
  // }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateTime.parse(date).toLocal();

    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }
}
