import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/death_activity_by_flock_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DeathActivityByFlockScreen extends StatefulWidget {
  final int? flockId; // Fixed spelling: flcokId -> flockId

  const DeathActivityByFlockScreen({super.key, this.flockId});

  @override
  State<DeathActivityByFlockScreen> createState() =>
      _DeathActivityByFlockScreenState();
}

class _DeathActivityByFlockScreenState
    extends State<DeathActivityByFlockScreen> {
  double? totalDeathPer;

  bool deathActivityInProgress = true;
  final List<DeathActivityByFlockModel> _deathActivityByFlockList = [];

  Future<void> _getDeathActivityApi() async {
    deathActivityInProgress = true;
    if (mounted) setState(() {});

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: Urls.deathActivityByFlockListUrl(widget.flockId.toString()),
        token: AuthController.accessToken,
      );

      if (response.isSuccess && response.responseData['success'] == true) {
        final responseData = response.responseData;
        _deathActivityByFlockList.clear();
        for (Map<String, dynamic> json in responseData['data']) {
          final modelall = DeathActivityByFlockModel.fromJson(json);
          _deathActivityByFlockList.add(modelall);
          totalDeathPer =
              ((totalDeathPer ?? 0.0) + (modelall.deadPercentage)) as double?;
          print(totalDeathPer);
        }
      } else {
        _showErrorSnackBar(response.errorMessage);
      }
    } catch (e) {
      _showErrorSnackBar("An error occurred: $e");
    } finally {
      if (mounted) {
        deathActivityInProgress = false;
        setState(() {});
      }
    }
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.red,
        content: Center(
          child: Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _getDeathActivityApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Death Activity By Flock',
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 22),
        ),
      ),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Expanded(
                child: deathActivityInProgress
                    ? const Center(child: CustomCircularProgressIndicator())
                    : _deathActivityByFlockList.isEmpty
                    ? const Center(child: Text("No records found"))
                    : SingleChildScrollView(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Table(
                            columnWidths: const {
                              0: FlexColumnWidth(0.5), // # Index
                              1: FlexColumnWidth(1.2), // shed
                              2: FlexColumnWidth(1.0), // Activity Date
                              3: FlexColumnWidth(0.6), // Age
                              4: FlexColumnWidth(1.0), // Stock (housing)
                              5: FlexColumnWidth(0.8), // Death
                              6: FlexColumnWidth(0.9), // Dead%
                            },
                            border: TableBorder.all(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                            children: [
                              // Header Row
                              TableRow(
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF4F6F9),
                                ),
                                children: [
                                  _buildHeaderCell("#"),
                                  _buildHeaderCell("Shed"),
                                  _buildHeaderCell("Date"),
                                  _buildHeaderCell("Age"),
                                  _buildHeaderCell("Stock"),
                                  _buildHeaderCell("Death"),
                                  _buildHeaderCell("Dead%"),
                                ],
                              ),

                              // Data Rows
                              ...List.generate(_deathActivityByFlockList.length, (
                                index,
                              ) {
                                final item = _deathActivityByFlockList[index];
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
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ),

                                    _buildDataCell(
                                      Text(
                                        '${item.shedCode}',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ),

                                    _buildDataCell(
                                      Text(
                                        formatDate(item.activityDate),
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ),
                                    _buildDataCell(
                                      Text(
                                        '${item.ageDay}',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ),
                                    _buildDataCell(
                                      Text(
                                        '${item.birdStock}',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ),
                                    _buildDataCell(
                                      Text(
                                        '${item.todayDead}',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                    ),
                                    _buildDataCell(
                                      Text(
                                        '${item.deadPercentage.toStringAsFixed(2)}%',
                                        style: const TextStyle(fontSize: 11),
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
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Total : ${totalDeathPer?.toStringAsFixed(2) ?? 0.0}",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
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

  final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
  return DateFormat('dd-MM-yy').format(parsedDate);
}

// --- Helpers ---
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
    height: 48,
    alignment: alignment,
    padding: const EdgeInsets.symmetric(horizontal: 4),
    child: child,
  );
}
