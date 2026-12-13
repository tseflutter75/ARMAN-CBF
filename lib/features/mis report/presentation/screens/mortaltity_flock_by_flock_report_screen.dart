import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/flock_by_flock_report_model.dart';
import 'package:armanhatcheryltd/features/mis%20report/presentation/screens/death_activity_by_flock_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FlockByFlockReportScreen extends StatefulWidget {
  final List<FlockByFlockReportModel> items;
  const FlockByFlockReportScreen({super.key, required this.items});

  @override
  State<FlockByFlockReportScreen> createState() =>
      _FlockByFlockReportScreenState();
}

class _FlockByFlockReportScreenState extends State<FlockByFlockReportScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.back();
            widget.items.clear();
          },
          icon: Icon(Icons.arrow_back),
        ),

        centerTitle: true,
        title: Text(
          "Mortality Ratio Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              // Title: Total Mortality Summary...................................................
              const SizedBox(height: 12),

              // Clean, Professional Combined Table
              Expanded(
                child: SingleChildScrollView(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Table(
                      columnWidths: const {
                        0: FlexColumnWidth(0.4),
                        1: FlexColumnWidth(2.0),
                        2: FlexColumnWidth(1.0),
                        3: FlexColumnWidth(0.8),
                        4: FlexColumnWidth(0.7),
                        5: FlexColumnWidth(0.8),
                      },
                      // Modern lightweight borders instead of heavy black dividers
                      border: TableBorder.all(
                        color: Colors.grey.shade200,
                        width: 1,
                      ),
                      children: [
                        // Header
                        TableRow(
                          decoration: const BoxDecoration(
                            color: Color(
                              0xFFF4F6F9,
                            ), // Subtle grey professional background
                          ),
                          children: [
                            _buildHeaderCell("#"),
                            _buildHeaderCell("Farm & Shed"),
                            _buildHeaderCell("Flock No."),
                            _buildHeaderCell("housing"),
                            _buildHeaderCell("death"),
                            _buildHeaderCell("Dead%"),
                          ],
                        ),

                        ...List.generate(widget.items.length, (index) {
                          final item = widget.items[index];
                          // Zebra striping effect for excellent data scannability
                          final isEven = index % 2 == 0;

                          Color deathBgColor = Colors.transparent;
                          if ((item.deathPercent ?? 0.0) >= 5.0) {
                            deathBgColor = const Color.fromARGB(255, 121, 8, 0);
                          } else if ((item.deathPercent ?? 0.0) >= 4.0 &&
                              (item.deathPercent ?? 0.0) < 5.0) {
                            deathBgColor = Colors.orange;
                          } else if ((item.deathPercent ?? 0.0) < 4.0) {
                            deathBgColor = Colors.green;
                          }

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
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                              _buildDataCell(
                                alignment: Alignment.centerLeft,
                                Text(
                                  "${item.farmer} ${item.shedCode}",
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                              _buildDataCell(
                                Text(
                                  item.flockNo.toString(),
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                              _buildDataCell(
                                Text(
                                  item.housing.toString(),
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                              _buildDataCell(
                                Text(
                                  item.death.toString(),
                                  style: const TextStyle(fontSize: 11),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Get.to(
                                    () => DeathActivityByFlockScreen(
                                      flockId: item.flockId,
                                    ),
                                  );
                                },
                                child: _buildDataCell(
                                  Container(
                                    height: 20,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: deathBgColor,
                                    ),
                                    child: Center(
                                      child: Text(
                                        item.deathPercent!.toStringAsFixed(2),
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
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// 2 table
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

Widget _buildDataCell(Widget child, {Alignment alignment = Alignment.center}) {
  return Container(
    height: 48, // Reduced from 55 to match clean dashboard design standards
    alignment: alignment,
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: child,
  );
}
