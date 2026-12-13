import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/farm%20batch/batch_single_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BatchSingleViewScreen extends StatefulWidget {
  final int? batchID;

  const BatchSingleViewScreen({super.key, required this.batchID});

  @override
  State<BatchSingleViewScreen> createState() => _BatchSingleViewScreenState();
}

class _BatchSingleViewScreenState extends State<BatchSingleViewScreen> {
  bool dealerInProgress = false;

  BatchSingleViewModel? batch;

  bool isBB = false;
  bool isGC = false;

  Future<void> _batchSingleViewApi(String id) async {
    dealerInProgress = true;
    setState(() {});

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: Urls.batchSingleViewShow(id),
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess && response.responseData['success'] == true) {
        final data = response.responseData['data'];

        batch = BatchSingleViewModel.fromJson(data);

        isBB = batch?.docTypeName?.trim().toLowerCase() == 'bb';

        isGC = batch?.docTypeName?.trim().toLowerCase() == 'gc';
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

  @override
  void initState() {
    super.initState();
    _batchSingleViewApi(widget.batchID.toString());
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
              "Farm Batch Details",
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
            : batch == null
            ? const Center(child: Text("Batch information not found"))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Batch Information
                    _infoField(
                      "Batch Open Date",
                      formatDate(batch!.flockOpenDate),
                    ),

                    // Farmer Information
                    _infoField(
                      "Dealer Name",
                      "${batch!.farmerName} (${batch!.masterBatchNo})",
                    ),

                    _infoField("Farm Name", batch!.farmerCode),

                    _infoField("Batch No", batch!.flockNo),

                    _infoField(
                      "Doc Received Date & Time",
                      formatDateDOC(batch!.receivedDate),
                    ),

                    // DOC Information
                    _infoField("Breed Name", batch!.breedName),
                    _infoField("Hatchery Name", batch!.brandName),

                    // DOC Quantity Information
                    _infoField("Starting DOC Quantity", batch!.startingDocQty),
                    _infoField("Box Mortality", batch!.boxMortality),
                    _infoField("Total DOC No", batch!.totalDocNo?.toString()),
                    _infoField("DOC Weight", batch!.docWeight?.toString()),

                    const SizedBox(height: 10),

                    // Other Information
                    _infoField("DOC Condition", batch!.docCondition),
                    _infoField("Remarks", batch!.remarks),

                    _infoField("Status", batch!.status == 1 ? "Open" : "Close"),
                    if (batch!.status == 0)
                      _infoField(
                        "Flock Close Date",
                        formatDate(batch!.flockCloseDate),
                      ),

                    const SizedBox(height: 15),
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

  String formatDateDOC(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateTime.parse(date).toLocal();

    return DateFormat('dd-MM-yyyy hh:mm a').format(parsedDate);
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateTime.parse(date).toLocal();

    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }
}
