import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/doc_type_model.dart';
import 'package:armanhatcheryltd/features/mis%20report/presentation/screens/report_by_zone_screen.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveFarmsZonesDetailsScreen extends StatefulWidget {
  final int? regionId;

  const ActiveFarmsZonesDetailsScreen({super.key, this.regionId});

  @override
  State<ActiveFarmsZonesDetailsScreen> createState() =>
      _ActiveFarmsZonesDetailsScreenState();
}

class _ActiveFarmsZonesDetailsScreenState
    extends State<ActiveFarmsZonesDetailsScreen> {
  String? zoneName;
  DocType? zoneDetails;
  int? resCount;

  bool activeZonesDetailsInProgress = true;
  Future<void> _getContractFarmReportApi() async {
    activeZonesDetailsInProgress = true;
    if (mounted) setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.activeFarmZonesDetailsUrl(widget.regionId.toString()),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final responseData = response.responseData;
      if (responseData != null) {
        zoneName = responseData['region_name'] ?? "";

        zoneDetails = DocType.fromJson(responseData);
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Center(
              child: Text(
                response.errorMessage,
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
    }

    if (mounted) {
      activeZonesDetailsInProgress = false;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    _getContractFarmReportApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: Text(
          zoneName != null ? "$zoneName Branch" : "Unknown Zone",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: activeZonesDetailsInProgress
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // ৩টি রো ডাইনামিক ভ্যালুসহ
                    _buildInfoRow(
                      'Broiler',
                      '${zoneDetails?.broilerCount ?? 0}',
                      const Color(0xFF5D52A3),
                      zoneDetails!.regionId!.toInt(),
                      zoneDetails!.broilerId!.toInt(),
                    ),
                    _buildInfoRow(
                      'GC-Broiler',
                      '${zoneDetails?.gcBroilerCount ?? 0}',
                      const Color(0xFF5D52A3),
                      zoneDetails!.regionId!.toInt(),
                      zoneDetails!.gcBroilerId!.toInt(),
                    ),
                    _buildInfoRow(
                      'Color Bird',
                      '${zoneDetails?.colorBirdCount ?? 0}',
                      const Color(0xFF5D52A3),
                      zoneDetails!.regionId!.toInt(),
                      zoneDetails!.colorBirdId!.toInt(),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  // Purple Rows Helper
  Widget _buildInfoRow(
    String label,
    String value,
    Color color,
    int zoneid,
    int doctypeid,
  ) {
    return GestureDetector(
      onTap: () {
        Get.to(
          () => ReportByZoneScreen(
            zoneId: zoneid,
            doctypeiD: doctypeid,
            ZoneName: zoneName,
          ),
        );
      },
      child: Container(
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
      ),
    );
  }
}
