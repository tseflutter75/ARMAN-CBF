import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/mis%20report/data/models/active_farms_zones_model.dart';
import 'package:armanhatcheryltd/features/mis%20report/presentation/screens/active_farms_zones_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveFarmsZonesListScreen extends StatefulWidget {
  final List<ActiveFarmZoneModel> items;
  final int? totalActiveFarmsZoneSum;

  const ActiveFarmsZonesListScreen({
    super.key,
    required this.items,
    this.totalActiveFarmsZoneSum,
  });

  @override
  State<ActiveFarmsZonesListScreen> createState() =>
      _ActiveFarmsZonesListScreenState();
}

class _ActiveFarmsZonesListScreenState
    extends State<ActiveFarmsZonesListScreen> {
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
        title: const Text(
          "Active Farms Zones",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
      ),
      body: ScreenBackground(
        child: Column(
          children: [
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return zoneCard(widget.items[index]);
              },
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Total: ${widget.totalActiveFarmsZoneSum}",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF8FA122),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  GestureDetector zoneCard(ActiveFarmZoneModel item) {
    return GestureDetector(
      onTap: () {
        Get.to(() => ActiveFarmsZonesDetailsScreen(regionId: item.regionId));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFF6A59A4),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              // Left Side: Region Name (Darker Purple area)
              Expanded(
                flex: 4,
                child: Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: const BoxDecoration(
                    color: const Color(0xFF5A4B93),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6),
                      bottomLeft: Radius.circular(6),
                    ),
                  ),
                  child: Text(
                    item.regionName ?? "",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              Container(width: 1, color: Colors.white.withOpacity(0.15)),

              // Right Side: Active Farms Count (Lighter Purple area)
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    "${item.activeFarms ?? 0}",
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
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
