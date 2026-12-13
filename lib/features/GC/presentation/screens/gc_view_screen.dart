import 'package:armanhatcheryltd/features/GC/presentation/screens/Reject%20Bird/reject_list_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/Farm%20Batch/batch_list_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/daily%20activity%20flock/daily_flock_view.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/feed%20issue/feed_issue_list_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/master_batch/master_batch_list_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/feed_receive/feed_receive_list_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/feed_return/feed_return_list_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/screens/sales_collection_listview_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/presentation/screens/Daily%20Flock%20Sales/flock_sales_view_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/house/shed_list_screen.dart';
import 'package:armanhatcheryltd/features/common/presentation/screens/main_nav_holder.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/gc_screen_background.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/farm/farm_info_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GCViewScreen extends StatefulWidget {
  const GCViewScreen({super.key});

  @override
  State<GCViewScreen> createState() => _GCViewScreenState();
}

class _GCViewScreenState extends State<GCViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Get.offAll(() => BottomNavControllerScreen());
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text(
          "Growing Charge",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: GcScreenBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.15,
              children: [
                buildMenuButton(
                  text: "Farm",
                  icon: Icons.agriculture,
                  colors: const [
                    Color(0xFF059669),
                    Color(0xFF064E3B),
                  ], // emerald (deep)
                  onTap: () => Get.to(() => FarmInfoListScreen()),
                ),
                buildMenuButton(
                  text: "House",
                  icon: Icons.warehouse_rounded,
                  colors: const [
                    Color(0xFF84CC16),
                    Color(0xFF4D7C0F),
                  ], // light green
                  onTap: () => Get.to(() => ShedListScreen()),
                ),
                buildMenuButton(
                  text: "Farm Batch",
                  icon: Icons.inventory_2_rounded,
                  colors: const [Color(0xFF06B6D4), Color(0xFF155E75)], // cyan
                  onTap: () => Get.to(() => BatchListScreen()),
                ),
                buildMenuButton(
                  text: "Daily Activity",
                  icon: Icons.calendar_month_rounded,
                  colors: const [
                    Color(0xFFEAB308),
                    Color(0xFF854D0E),
                  ], // golden yellow
                  onTap: () => Get.to(() => DailyFlockViewScreen()),
                ),
                buildMenuButton(
                  text: "Feed Receive",
                  icon: Icons.move_to_inbox_rounded,
                  colors: const [Color(0xFFF43F5E), Color(0xFF9F1239)], // rose
                  onTap: () => Get.to(() => FeedReceiveListScreen()),
                ),
                buildMenuButton(
                  text: "Feed Issue",
                  icon: Icons.outbox_rounded,
                  colors: const [
                    Color(0xFFA855F7),
                    Color(0xFF7E22CE),
                  ], // purple
                  onTap: () => Get.to(() => FeedIssueListScreen()),
                ),
                buildMenuButton(
                  text: "Feed Return",
                  icon: Icons.assignment_return_rounded,
                  colors: const [
                    Color(0xFF3B82F6),
                    Color(0xFF1E40AF),
                  ], // royal blue
                  onTap: () => Get.to(() => FeedReturnListScreen()),
                ),
                buildMenuButton(
                  text: "Reject Bird",
                  icon: Icons.remove_circle_outline,
                  colors: const [
                    Color(0xFFDC2626),
                    Color(0xFF7F1D1D),
                  ], // crimson
                  onTap: () => Get.to(() => RejectBirdListScreen()),
                ),
                buildMenuButton(
                  text: "Daily Sales",
                  icon: Icons.bar_chart,
                  colors: const [
                    Color(0xFF78716C),
                    Color(0xFF292524),
                  ], // stone / charcoal
                  onTap: () => Get.to(() => FlockSalesViewScreen()),
                ),
                buildMenuButton(
                  text: "Sales Collection",
                  icon: Icons.payments_rounded,
                  colors: const [
                    Color(0xFFFB923C),
                    Color(0xFF9A3412),
                  ], // burnt orange
                  onTap: () => Get.to(() => SalesCollectionListScreen()),
                ),
                // buildMenuButton(
                //   text: "Farm",
                //   icon: Icons.agriculture,
                //   colors: const [Color(0xFF12B981), Color(0xFF15803D)],
                //   onTap: () {
                //     Get.to(() => FarmInfoListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "House",
                //   icon: Icons.warehouse_rounded,
                //   colors: const [Color(0xFF65A30D), Color(0xFF15803D)],
                //   onTap: () {
                //     Get.to(() => ShedListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Farm Batch",
                //   icon: Icons.inventory_2_rounded,
                //   colors: const [Color(0xFF0EA5E9), Color(0xFF0369A1)],
                //   onTap: () {
                //     Get.to(() => BatchListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Daily Activity",
                //   icon: Icons.calendar_month_rounded,
                //   colors: const [Color(0xFFF59E0B), Color(0xFFEA580C)],
                //   onTap: () {
                //     Get.to(() => DailyFlockViewScreen());
                //   },
                // ),
                // buildMenuButton(
                //   text: "Feed Receive",
                //   icon: Icons.inventory_2_rounded,

                //   colors: const [Color(0xFFEC4899), Color(0xFFBE185D)],

                //   onTap: () {
                //     Get.to(() => FeedReceiveListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Feed Issue",
                //   icon: Icons.outbox_rounded,
                //   colors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                //   onTap: () {
                //     Get.to(() => FeedIssueListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Feed Return",
                //   icon: Icons.assignment_return_rounded,
                //   colors: const [Color(0xFF0EA5E9), Color(0xFF0369A1)],
                //   onTap: () {
                //     Get.to(() => FeedReturnListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Reject Bird",
                //   icon: Icons.remove_circle_outline,
                //   colors: const [Color(0xFFF59E0B), Color(0xFFEA580C)],
                //   onTap: () {
                //     Get.to(() => RejectBirdListScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Daily Sales",
                //   icon: Icons.bar_chart,
                //   colors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                //   onTap: () {
                //     Get.to(() => FlockSalesViewScreen());
                //   },
                // ),

                // buildMenuButton(
                //   text: "Sales Collection",
                //   icon: Icons.bar_chart,
                //   colors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                //   onTap: () {
                //     Get.to(() => SalesCollectionListScreen());
                //   },
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Menu Button
  Widget buildMenuButton({
    required String text,
    required IconData icon,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: colors.first.withOpacity(0.25),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 42, color: Colors.white),

              const SizedBox(height: 14),

              Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
