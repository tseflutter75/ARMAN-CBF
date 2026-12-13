import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/DashBoard/data/open_master_batch_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OpenMasterBatchScreen extends StatefulWidget {
  const OpenMasterBatchScreen({super.key});

  @override
  State<OpenMasterBatchScreen> createState() => _OpenMasterBatchScreenState();
}

class _OpenMasterBatchScreenState extends State<OpenMasterBatchScreen> {
  final formatter = NumberFormat('#,##0');
  final List<OpenMasterBatchModel> _openMasterBatchList = [];
  bool reportbyZoneInProgress = false;
  Future<void> _OpenMasterBatchApi() async {
    reportbyZoneInProgress = true;
    setState(() {});
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.openMasterBatchUrl,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final responseData = response.responseData;

      for (Map<String, dynamic> json
          in responseData['data']['batches']['data']) {
        final modelall = OpenMasterBatchModel.fromJson(json);
        _openMasterBatchList.add(modelall);
      }
    } else {
      // ignore: use_build_context_synchronously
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

    if (mounted) {
      reportbyZoneInProgress = false;
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _OpenMasterBatchApi();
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
          "Open Master Batch",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 6, right: 6),
            child: Column(
              children: [
                const SizedBox(height: 6),

                // Table Header
                Container(
                  color: const Color(0xFF5D52A3),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Table(
                    columnWidths: const {
                      0: FlexColumnWidth(0.5),
                      1: FlexColumnWidth(1.8),
                      2: FlexColumnWidth(1.1),
                      3: FlexColumnWidth(0.8),
                      4: FlexColumnWidth(1.1),
                    },
                    children: [
                      TableRow(
                        children: [
                          _buildHeaderCell("#"),
                          _buildHeaderCell("Dealer"),
                          _buildHeaderCell("Open Date"),
                          _buildHeaderCell("Batch"),
                          _buildHeaderCell("Doc No"),
                        ],
                      ),
                    ],
                  ),
                ),

                // Table Body
                Expanded(
                  child: Visibility(
                    visible: reportbyZoneInProgress == false,
                    replacement: CustomCircularProgressIndicator(),
                    child: ListView.builder(
                      itemCount: _openMasterBatchList.length,
                      itemBuilder: (context, index) {
                        final item = _openMasterBatchList[index];

                        return Container(
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: Colors.black26,
                                width: 0.5,
                              ),
                            ),
                          ),
                          child: Table(
                            columnWidths: const {
                              0: FlexColumnWidth(0.5),
                              1: FlexColumnWidth(1.8),
                              2: FlexColumnWidth(1.1),
                              3: FlexColumnWidth(0.8),
                              4: FlexColumnWidth(1.1),
                            },
                            children: [
                              TableRow(
                                children: [
                                  // #
                                  _buildDataCell(
                                    Text(
                                      (index + 1).toString(),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 9),
                                    ),
                                  ),

                                  // Dealer
                                  _buildDataCell(
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        item.farmerName ?? "N/A",
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                          fontSize: 9,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Open Date
                                  _buildDataCell(
                                    Text(
                                      getDate(item.openDate ?? "N/A"),
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 9),
                                    ),
                                  ),

                                  // Batch
                                  _buildDataCell(
                                    Text(
                                      item.batchNo ?? "N/A",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 9),
                                    ),
                                  ),

                                  // Doc No
                                  _buildDataCell(
                                    Text(
                                      item.noOfDoc?.toString() ?? "N/A",
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(fontSize: 9),
                                    ),
                                  ),
                                ],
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
      ),
    );
  }

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  // 2 table
  Widget _buildHeaderCell(String text) {
    return Container(
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        border: Border(right: BorderSide(color: Colors.white30, width: 0.5)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _buildDataCell(Widget child) {
    return Container(
      height: 55,
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        border: Border(right: BorderSide(color: Colors.black26, width: 0.5)),
      ),
      child: child,
    );
  }
}
