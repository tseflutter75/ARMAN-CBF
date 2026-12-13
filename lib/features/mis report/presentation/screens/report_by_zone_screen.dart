import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/report_by_zone_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ReportByZoneScreen extends StatefulWidget {
  final int? zoneId;
  final int? doctypeiD;
  final String? ZoneName;
  const ReportByZoneScreen({
    super.key,
    this.zoneId,
    this.doctypeiD,
    this.ZoneName,
  });

  @override
  State<ReportByZoneScreen> createState() => _ReportByZoneScreenState();
}

class _ReportByZoneScreenState extends State<ReportByZoneScreen> {
  final List<ZoneByReport> _reportByZoneList = [];
  String? doctype;
  int? totalFlocks;
  int? totalHousing;
  int? totalDeath;
  int? totalSold;
  int? totalLive;
  int number = 1;
  final formatter = NumberFormat('#,##0');

  bool reportbyZoneInProgress = false;
  Future<void> _getReportByZoneApi() async {
    reportbyZoneInProgress = true;
    setState(() {});
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.reportByZoneListUrl(
        widget.zoneId.toString(),
        widget.doctypeiD.toString(),
      ),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final responseData = response.responseData;

      doctype = responseData['doc_type'] ?? "";
      totalFlocks = responseData['totalFlocks'] ?? 0;
      totalHousing = responseData['totalHousing'] ?? 0;
      totalDeath = responseData['totalDeath'] ?? 0;
      totalSold = responseData['totalSold'] ?? 0;
      totalLive = responseData['totalLive'] ?? 0;

      for (Map<String, dynamic> json in responseData['data']) {
        final modelall = ZoneByReport.fromJson(json);
        _reportByZoneList.add(modelall);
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
    _getReportByZoneApi();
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
        title: Text(
          "${widget.ZoneName.toString()} Branch",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 3, right: 3),
            child: Column(
              children: [
                const SizedBox(height: 6),

                // 1 table for total
                Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1.4), // Bird Type
                    1: FlexColumnWidth(0.9), // Flocks
                    2: FlexColumnWidth(1.2), // Housing
                    3: FlexColumnWidth(1.0), // Death
                    4: FlexColumnWidth(1.0), // Sold
                    5: FlexColumnWidth(1.1), // Live
                  },
                  border: TableBorder.all(
                    color: const Color(0xFF3D3535),
                    width: 1,
                  ),
                  defaultVerticalAlignment: TableCellVerticalAlignment.top,
                  children: [
                    // ১. data row grey
                    _buildRow(
                      [
                        "Bird Type",
                        "Flocks",
                        "Housing",
                        "Death",
                        "Sold",
                        "Live",
                      ],
                      const Color(0xFFD5D5D5),
                      isBold: true,
                    ),

                    // ২. data row white
                    _buildRow([
                      doctype ?? "",
                      (totalFlocks ?? 0).toString(),
                      (totalHousing ?? 0).toString(),
                      (totalDeath ?? 0).toString(),
                      (totalSold ?? 0).toString(),
                      (totalLive ?? 0).toString(),
                    ], Colors.white),

                    // ৩. data row green
                    _buildRow(
                      [
                        "Total",
                        (totalFlocks ?? 0).toString(),
                        (totalHousing ?? 0).toString(),
                        (totalDeath ?? 0).toString(),
                        (totalSold ?? 0).toString(),
                        (totalLive ?? 0).toString(),
                      ],
                      const Color(0xFFB0C426),
                      isBold: true,
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // --- table header list---
                Container(
                  color: const Color(0xFF5D52A3), // ইমেজের মতো পার্পল হেডার
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Table(
                    columnWidths: const {
                      0: FlexColumnWidth(0.5),
                      1: FlexColumnWidth(1.8), // Farmer (একটু বড় জায়গা)
                      2: FlexColumnWidth(1.1), // Flock
                      3: FlexColumnWidth(0.7), // Age
                      4: FlexColumnWidth(1.1), // Housing
                      5: FlexColumnWidth(1.2), // Death
                      6: FlexColumnWidth(0.7), // Sold
                      7: FlexColumnWidth(1.0), // Live
                    },
                    children: [
                      TableRow(
                        children: [
                          _buildHeaderCell("#"),
                          _buildHeaderCell("Farm"),
                          _buildHeaderCell("Flock"),
                          _buildHeaderCell("Age"),
                          _buildHeaderCell("Housing"),
                          _buildHeaderCell("Death"),
                          _buildHeaderCell("Sold"),
                          _buildHeaderCell("Live"),
                        ],
                      ),
                    ],
                  ),
                ),

                // --- টেবিল বডি (ListView.builder) ---
                Expanded(
                  child: Visibility(
                    visible: reportbyZoneInProgress == false,
                    replacement: CustomCircularProgressIndicator(),
                    child: ListView.builder(
                      itemCount: _reportByZoneList.length,
                      itemBuilder: (context, index) {
                        final item = _reportByZoneList[index];

                        Color deathBgColor = Colors.transparent;
                        if ((item.deathPercent ?? 0.0) >= 5.0) {
                          deathBgColor = const Color.fromARGB(255, 119, 56, 56);
                        } else if ((item.deathPercent ?? 0.0) >= 4.0 &&
                            (item.deathPercent ?? 0.0) < 5.0) {
                          deathBgColor = const Color(0xFFD4AC0D);
                        } else if ((item.deathPercent ?? 0.0) < 4.0) {
                          deathBgColor = Colors.white;
                        }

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
                            // হেডার আর বডির columnWidths অবশ্যই হুবহু সেম হতে হবে
                            columnWidths: const {
                              0: FlexColumnWidth(0.5),
                              1: FlexColumnWidth(1.8),
                              2: FlexColumnWidth(1.1),
                              3: FlexColumnWidth(0.7),
                              4: FlexColumnWidth(1.1),
                              5: FlexColumnWidth(1.2),
                              6: FlexColumnWidth(0.7),
                              7: FlexColumnWidth(1.0),
                            },
                            children: [
                              TableRow(
                                children: [
                                  // #
                                  _buildDataCell(
                                    Text(
                                      (index + 1).toString(),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),

                                  // Farmer Column
                                  _buildDataCell(
                                    Text(
                                      item.farmer.toString(),
                                      style: const TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  // Flock Column
                                  _buildDataCell(
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          item.flockNo.toString(),
                                          style: const TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        const Divider(
                                          height: 4,
                                          color: Colors.black38,
                                          indent: 2,
                                          endIndent: 2,
                                        ),
                                        Text(
                                          item.docType.toString(),
                                          style: const TextStyle(
                                            fontSize: 9,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Age Column
                                  _buildDataCell(
                                    Text(
                                      "${item.ageDay}",
                                      style: const TextStyle(fontSize: 10),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  // Housing Column
                                  _buildDataCell(
                                    Text(
                                      "${item.housing}",
                                      style: const TextStyle(fontSize: 10),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),

                                  // Death Column (With Background)
                                  Container(
                                    height: 55,
                                    alignment: Alignment.center,

                                    decoration: BoxDecoration(
                                      color: deathBgColor,
                                      border: const Border(
                                        right: BorderSide(
                                          color: Colors.black26,
                                          width: 0.5,
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "${item.death}",
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: deathBgColor == Colors.white
                                                ? Colors.black
                                                : Colors.white,
                                          ),
                                        ),
                                        Text(
                                          "${item.deathPercent}%",
                                          style: TextStyle(
                                            fontSize: 9,
                                            color: deathBgColor == Colors.white
                                                ? Colors.black
                                                : Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Sold Column
                                  _buildDataCell(
                                    Text(
                                      "${item.sold}",
                                      style: const TextStyle(fontSize: 10),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  // Live Column
                                  _buildDataCell(
                                    Text(
                                      "${item.live}",
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.center,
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

  // 1 table
  TableRow _buildRow(List<String> cells, Color bgColor, {bool isBold = false}) {
    return TableRow(
      decoration: BoxDecoration(color: bgColor),
      children: cells.map((text) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
              color: const Color(0xFF2C3E50),
            ),
          ),
        );
      }).toList(),
    );
  }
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
