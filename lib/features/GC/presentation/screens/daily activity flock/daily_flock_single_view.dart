import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/daily_activity_single_view_model.dart';
import 'package:flutter/material.dart';

class DailyFlockActivitySingleView extends StatefulWidget {
  final int? id;
  const DailyFlockActivitySingleView({super.key, this.id});

  @override
  State<DailyFlockActivitySingleView> createState() =>
      _DailyFlockActivitySingleViewState();
}

class _DailyFlockActivitySingleViewState
    extends State<DailyFlockActivitySingleView> {
  int? feedStock;

  bool dailyActivityInProgress = false;
  FarmActivitySingleListModel? item;
  Future<void> _getDailyActivitySingleApi() async {
    if (dailyActivityInProgress) return;
    dailyActivityInProgress = true;
    setState(() {});

    final response = await NetworkCaller.getRequest(
      url: Urls.dailyActivitySingleViewUrl(widget.id.toString()),
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData['status'] == true) {
      feedStock = response.responseData['data']['feed_stock'];
      final activity = response.responseData['data']?['flock_activity'];

      if (activity != null) {
        item = FarmActivitySingleListModel.fromJson(activity);
      }
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(response.errorMessage),
        ),
      );
    }

    if (mounted) setState(() => dailyActivityInProgress = false);
  }

  @override
  void initState() {
    super.initState();
    _getDailyActivitySingleApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Daily Flock Activity",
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
      body: dailyActivityInProgress
          ? const Center(child: CircularProgressIndicator())
          : item == null
          ? const Center(child: Text("No Data Found"))
          : ScreenBackground(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _sectionTitle("Flock Information"),
                    _field(
                      "Dealer-Shed-Batch",
                      "${item?.flockName},  (${item?.farmerCode})  (${item?.flockNo})",
                    ),
                    SizedBox(height: 10),
                    _responsiveGrid([
                      _field("Age Day", item?.ageDay),
                      _field("Activity Date", item?.activityDate),
                      // _field("Bird Type", item?.birdType),
                    ]),
                    const SizedBox(height: 20),

                    _sectionTitle("Mortality Information"),
                    _field("Cause of Dead", item?.causeOfDeadName),
                    const SizedBox(height: 10),
                    _responsiveGrid([
                      _field("Today's Dead", item?.totalDeadToday),
                      _field("Bird Qty (Opening):", item?.totalBird),
                      _field("Total Dead", item?.totalDead),
                      _field("Dead (%)", item?.deadPercentage),
                      _field("Bird Stock", item?.totalFirmBird),
                      _field("Natural Dead", item?.naturalDead),
                      _field("Culled Dead", item?.culledDead),
                      _field("Temperature", item?.temperature),
                      _field("Humidity", item?.humidity),
                      _field("Vet Medicine", item?.veterinaryMedicine),
                    ]),
                    const SizedBox(height: 20),

                    // feed...
                    _sectionTitle("Feed Information"),
                    _field("Item", item?.itemName),
                    const SizedBox(height: 10),

                    _responsiveGrid([
                      _field(
                        "Daily Feed Intake(gm)",
                        item?.totalFeedWeightUsedToday,
                      ),
                      _field(
                        "Feed Used GM",
                        gmCalculation(
                          item?.totalFeedWeightUsedToday,
                          item?.totalFirmBird,
                        ).toStringAsFixed(3),
                      ),
                      _field("Feed Stock (Opening):", item?.feedStockOpening),
                      _field(
                        "Today's Feed (Standard):",
                        item?.totalFeedWeightIssued,
                      ),
                      _field("Cum. (Standard):", item?.totalFeedWeightUsed),
                      _field("Cum. (Actual):", item?.averageBodyWeight),
                      _field("Feed Stock", feedStock),
                    ]),
                    const SizedBox(height: 20),

                    _sectionTitle("Weight Information"),
                    _responsiveGrid([
                      _field("Body Weight", item?.totalGainedWeightToday),
                      _field("Body Weight(Standard)", item?.weightStd),
                      _field(
                        "Water Sanitized 3 PPM:",
                        isSanitized(item?.isSanitized),
                      ),
                      _field("FCR (STD)", item?.fcrStd),
                      _field("FCR (Actual)", item?.fcr),
                    ]),
                  ],
                ),
              ),
            ),
    );
  }

  double gmCalculation(int? val1, int? val2) {
    return (val1 != null && val2 != null && val2 != 0)
        ? (val1 / val2) * 1000
        : 0.0;
  }

  String isSanitized(int? val) {
    if (val == 0) {
      return "No";
    }

    return "Yes";
  }

  Widget _sectionTitle(String title) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xff0B1F47),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Unified field handler that safely converts dynamic values/nulls to strings
  Widget _field(String label, dynamic value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F3F5),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            value?.toString() ?? "-",
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  // Replaced complex manual calculations with a clean GridView
  Widget _responsiveGrid(List<Widget> children) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: children.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent:
            320, // Grid items grow up to 320px wide before adding a column
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 74, // Fixed height for consistency
      ),
      itemBuilder: (context, index) => children[index],
    );
  }
}
