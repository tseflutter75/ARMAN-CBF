import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/flock_by_flock_report_model.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/mortality_ratio_model.dart';
import 'package:armanhatcheryltd/features/mis%20report/presentation/screens/active_farms_zones_list_screen.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/active_farms_zones_model.dart';
import 'package:armanhatcheryltd/features/mis%20report/presentation/screens/mortaltity_flock_by_flock_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ContactFarmingReportPage extends StatefulWidget {
  const ContactFarmingReportPage({super.key});

  @override
  State<ContactFarmingReportPage> createState() =>
      _ContactFarmingReportPageState();
}

class _ContactFarmingReportPageState extends State<ContactFarmingReportPage> {
  bool contractFarmInProgress = false;
  int? activeFarm;
  int? dwonTimeFarm;
  int? newRegistered;
  int? totalRegistered;
  int? totalBroiler;
  int? totalGcBroiler;
  // int? totalSum;
  int? totalLiveBirds;
  int? totalDoc;
  int? totalMortals;
  double? totalMortalityPercentange;
  double? totalLivePercentange;

  int? totalActiveFarmsZoneSum;
  bool flockByFlockInProgress = false;
  List<FlockByFlockReportModel> _flockByFlockReportList = [];

  final formatter = NumberFormat('#,##0');

  final List<ActiveFarmZoneModel> _activeFarmZonesList = [];
  Future<void> _getContractFarmReportApi() async {
    contractFarmInProgress = true;
    setState(() {});
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.contractFarmReportListUrl,
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData['success'] == true) {
      final responseData = response.responseData;

      activeFarm = responseData['active_farms'] ?? 0;
      dwonTimeFarm = responseData['total_down_time_farms'] ?? 0;
      newRegistered = responseData['total_new_registered_farms'] ?? 0;
      totalRegistered = responseData['totalRegisteredFarms'] ?? 0;
      totalLiveBirds = responseData['total_live'] ?? 0;
      totalDoc = int.tryParse('${responseData['total_doc']}') ?? 0;
      totalMortals = int.tryParse('${responseData['total_mortals']}') ?? 0;
      totalMortalityPercentange = double.parse(
        (double.tryParse('${responseData['mortality_percentage'] ?? 0}') ?? 0)
            .toStringAsFixed(2),
      );
      totalLivePercentange = double.parse(
        (double.tryParse('${responseData['live_percentage'] ?? 0}') ?? 0)
            .toStringAsFixed(2),
      );

      final liveBirds = responseData['liveBirds'] ?? {};
      totalBroiler = (liveBirds['Broiler'] as num?)?.toInt() ?? 0;
      totalGcBroiler = (liveBirds['GC-Broiler'] as num?)?.toInt() ?? 0;

      // totalSum = (totalBroiler ?? 0) + (totalGcBroiler ?? 0);

      for (Map<String, dynamic> json in responseData['active_farms_zones']) {
        final modelall = ActiveFarmZoneModel.fromJson(json);
        _activeFarmZonesList.add(modelall);

        totalActiveFarmsZoneSum =
            (totalActiveFarmsZoneSum ?? 0) + (modelall.activeFarms ?? 0);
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
      contractFarmInProgress = false;
      setState(() {});
    }
  }

  // morlatiy ratio list

  bool mortalityInProgress = false;
  List<MortalityRatioModel> _mortalityList = [];

  Future<void> _getMortalityRatioApi() async {
    mortalityInProgress = true;
    _mortalityList.clear();
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.mortalityRatioList,
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData['success'] == true) {
      final responseData = response.responseData;

      for (final zone in responseData['data']) {
        zone.forEach((key, value) {
          // Skip zone info
          if (key == 'zone_id' || key == 'zone_name') return;

          _mortalityList.add(
            MortalityRatioModel.fromJson(
              zone: zone,
              category: key,
              item: value,
            ),
          );
        });
      }
    }

    mortalityInProgress = false;

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getContractFarmReportApi();
    _getMortalityRatioApi();
  }

  @override
  Widget build(BuildContext context) {
    print("m id");

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        centerTitle: true,
        title: const Text(
          'Contact Farming',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ScreenBackground(
        child: RefreshIndicator(
          onRefresh: () async {
            _mortalityList.clear();
            _activeFarmZonesList.clear();
            await _getContractFarmReportApi();
            await _getMortalityRatioApi();
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 12, right: 12),
              child: Column(
                children: [
                  headerReport(),

                  const SizedBox(height: 10),

                  // White Main Card Container
                  Visibility(
                    visible:
                        contractFarmInProgress == false &&
                        mortalityInProgress == false,
                    replacement: Center(
                      child: CustomCircularProgressIndicator(),
                    ),
                    child: Card(
                      elevation: 4,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            // Title: Contact Farming
                            const Text(
                              'Farms Summary',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2C3E50),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Info Rows................................................................
                            GestureDetector(
                              onTap: () {
                                Get.to(
                                  () => ActiveFarmsZonesListScreen(
                                    items: _activeFarmZonesList,
                                    totalActiveFarmsZoneSum:
                                        totalActiveFarmsZoneSum,
                                  ),
                                );
                              },
                              child: _buildInfoRow(
                                'Active Firm',
                                '${activeFarm ?? 0}',
                                const Color(0xFF5D52A3),
                              ),
                            ),
                            _buildInfoRow(
                              'Down Time Firm',
                              '${dwonTimeFarm ?? 0}',
                              const Color(0xFF675AA9),
                            ),
                            _buildInfoRow(
                              'Performance Issue',
                              '0',
                              const Color(0xFF7365B4),
                            ),
                            _buildInfoRow(
                              'New Registered Firm',
                              '${newRegistered ?? 0}',
                              const Color(0xFF7E70BF),
                            ),

                            _buildTotalRow(
                              'Total Registered Firm',
                              '${totalRegistered ?? 0}',
                              Color(0xFFF4F6F9),
                              Color.fromARGB(255, 235, 237, 240),
                            ),
                            const SizedBox(height: 16),

                            // Title: Total Mortality Summary...................................................
                            const Text(
                              'Total Mortality Summary',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2C3E50),
                              ),
                            ),
                            const SizedBox(height: 12),

                            // Clean, Professional Combined Table
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Table(
                                columnWidths: const {
                                  0: FlexColumnWidth(0.5),
                                  1: FlexColumnWidth(1.8),
                                  2: FlexColumnWidth(1.1),
                                  3: FlexColumnWidth(0.7),
                                },
                                // Modern lightweight borders instead of heavy black dividers
                                border: TableBorder.all(
                                  color: Colors.grey.shade200,
                                  width: 1,
                                ),
                                children: [
                                  // 1. Header Row
                                  TableRow(
                                    decoration: const BoxDecoration(
                                      color: Color(
                                        0xFFF4F6F9,
                                      ), // Subtle grey professional background
                                    ),
                                    children: [
                                      _buildHeaderCell("#"),
                                      _buildHeaderCell("Zone"),
                                      _buildHeaderCell("Percentage"),
                                      _buildHeaderCell("Flock"),
                                    ],
                                  ),

                                  // 2. Data Rows generated cleanly from your model list
                                  ...List.generate(_mortalityList.length, (
                                    index,
                                  ) {
                                    final itemM = _mortalityList[index];
                                    // Zebra striping effect for excellent data scannability
                                    final isEven = index % 2 == 0;

                                    return TableRow(
                                      decoration: BoxDecoration(
                                        color: isEven
                                            ? Colors.white
                                            : Colors.grey.shade50,
                                      ),
                                      children: [
                                        _buildDataCell(
                                          Text(
                                            '${index + 1}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        _buildDataCell(
                                          alignment: Alignment.centerLeft,
                                          Text(
                                            itemM.zoneName ?? "",

                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        _buildDataCell(
                                          Text(
                                            itemM.percentage.toString(),
                                            style: TextStyle(fontSize: 12),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            await _flockByFlockReportApi(itemM);
                                            Get.to(
                                              () => FlockByFlockReportScreen(
                                                items: _flockByFlockReportList,
                                              ),
                                            );
                                          },
                                          child: _buildDataCell(
                                            Container(
                                              height: 20,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFFD580),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  '${itemM.totalFlock ?? 0}',
                                                  style: TextStyle(
                                                    fontSize: 12,

                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Summary Header..................................................................
                            const Text(
                              'Total Live Birds Summary',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 15),

                            // Data Table
                            Table(
                              border: TableBorder.all(
                                color: Colors.grey.shade300,
                                width: 1,
                              ),
                              columnWidths: const {
                                0: FlexColumnWidth(1.2),
                                1: FlexColumnWidth(1),
                              },
                              children: [
                                // Table Header
                                const TableRow(
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF4F6F9),
                                  ),
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        'Birds Type',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        'Live Birds (Pcs)',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                                // Table Row 1
                                TableRow(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        'Gc Broiler',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        formatter.format(totalGcBroiler ?? 0),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  ],
                                ),
                                // Table Row 2
                                TableRow(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        'Broiler',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.orange,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        formatter.format(totalBroiler ?? 0),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  ],
                                ),
                                // Table Footer Row
                                TableRow(
                                  decoration: const BoxDecoration(
                                    color: Color.fromARGB(255, 248, 255, 208),
                                  ),
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(10.0),
                                      child: Text(
                                        'Total Live Birds',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Text(
                                        formatter.format(totalLiveBirds ?? 0),

                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 1 part header card
  Card headerReport() {
    return Card(
      elevation: 4,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // DOC Section
            Expanded(
              child: Text(
                'Housing\n${formatter.format(totalDoc ?? 0)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF5D52A3),
                ),
              ),
            ),

            // মাঝখানের ডিভাইডার (বর্ডার)
            Container(height: 30, width: 1, color: Colors.grey.shade300),

            // Mortal Section
            Expanded(
              child: Text(
                'Mortality\n${formatter.format(totalMortals ?? 0)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),

            Container(height: 30, width: 1, color: Colors.grey.shade300),

            // Live Birds Section (Blinking)
            Expanded(
              child: Column(
                children: [
                  Text(
                        'Live Birds',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      )
                      .animate(
                        onPlay: (controller) =>
                            controller.repeat(reverse: true),
                      )
                      .fade(duration: 800.ms, curve: Curves.easeInOut),

                  Text(
                    formatter.format(totalLiveBirds ?? 0),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Purple Rows Helper
  Widget _buildInfoRow(String label, String value, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      height: 45,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          VerticalDivider(
            color: Colors.white.withOpacity(0.3),
            width: 1,
            thickness: 1,
          ),
          Expanded(
            flex: 4,
            child: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Green Total Row Helper
  Widget _buildTotalRow(
    String label,
    String value,
    Color leftColor,
    Color rightColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 8),
      height: 45,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: leftColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6),
                  bottomLeft: Radius.circular(6),
                ),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: rightColor,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(6),
                  bottomRight: Radius.circular(6),
                ),
              ),
              child: Text(
                value,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // for mortality
  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Color(0xFF34495E),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildDataCell(
    Widget child, {
    Alignment alignment = Alignment.center,
  }) {
    return Container(
      height: 48, // Reduced from 55 to match clean dashboard design standards
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: child,
    );
  }

  // post

  Future<void> _flockByFlockReportApi(MortalityRatioModel item) async {
    if (flockByFlockInProgress) return;

    flockByFlockInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {"flock_ids": item.flockIds};

    ApiResponse response = await NetworkCaller.postRequest(
      url: Urls.flockReportByFlockEntryUrl,
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData['success'] == true) {
      final responseData = response.responseData;
      for (Map<String, dynamic> json in responseData['data']) {
        final modelall = FlockByFlockReportModel.fromJson(json);
        _flockByFlockReportList.add(modelall);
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
    flockByFlockInProgress = false;
    setState(() {});
  }
}
