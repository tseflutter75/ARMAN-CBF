import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/Dealer/farm_info_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/Reject%20Bird/reject_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/Farm%20Batch/batch_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/daily%20activity%20flock/daily_flock_view.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/feed%20issue/feed_issue_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/master_batch/master_batch_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/feed_receive/feed_receive_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/feed_return/feed_return_list_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/sales%20collection/screens/sales_collection_listview_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/sales/presentation/screens/Daily%20Flock%20Sales/flock_sales_view_screen.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/Farm/shed_list_screen.dart';
import 'package:armanhatcheryltd/features/common/presentation/screens/main_nav_holder.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/bb_screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BBViewScreen extends StatefulWidget {
  const BBViewScreen({super.key});

  @override
  State<BBViewScreen> createState() => _BBViewScreenState();
}

class _BBViewScreenState extends State<BBViewScreen> {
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
          "Buy Back",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BbScreenBackground(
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
                  text: "Dealer",
                  icon: Icons.agriculture,
                  colors: const [Color(0xFF12B981), Color(0xFF15803D)],
                  onTap: () {
                    Get.to(() => FarmInfoListScreen());
                  },
                ),

                buildMenuButton(
                  text: "Farm",
                  icon: Icons.warehouse_rounded,
                  colors: const [Color(0xFF65A30D), Color(0xFF15803D)],
                  onTap: () {
                    Get.to(() => ShedListScreen());
                  },
                ),
                buildMenuButton(
                  text: "Master Batch",
                  icon: Icons.inventory_2_rounded,
                  colors: const [
                    Color.fromARGB(255, 196, 61, 189),
                    Color.fromARGB(255, 236, 5, 236),
                  ],
                  onTap: () {
                    Get.to(() => MasterBatchListScreen());
                  },
                ),
                buildMenuButton(
                  text: "Farm Batch",
                  icon: Icons.inventory_2_rounded,
                  colors: const [Color(0xFF0EA5E9), Color(0xFF0369A1)],
                  onTap: () {
                    Get.to(() => BatchListScreen());
                  },
                ),

                buildMenuButton(
                  text: "Daily Activity",
                  icon: Icons.calendar_month_rounded,
                  colors: const [Color(0xFFF59E0B), Color(0xFFEA580C)],
                  onTap: () {
                    Get.to(() => DailyFlockViewScreen());
                  },
                ),
                buildMenuButton(
                  text: "Feed Receive",
                  icon: Icons.move_to_inbox_rounded,

                  colors: const [Color(0xFFEC4899), Color(0xFFBE185D)],

                  onTap: () {
                    Get.to(() => FeedReceiveListScreen());
                  },
                ),

                buildMenuButton(
                  text: "Feed Issue",
                  icon: Icons.outbox_rounded,
                  colors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                  onTap: () {
                    Get.to(() => FeedIssueListScreen());
                  },
                ),

                buildMenuButton(
                  text: "Feed Return",
                  icon: Icons.assignment_return_rounded,
                  colors: const [Color(0xFF0EA5E9), Color(0xFF0369A1)],
                  onTap: () {
                    Get.to(() => FeedReturnListScreen());
                  },
                ),

                buildMenuButton(
                  text: "Reject Bird",
                  icon: Icons.remove_circle_outline,
                  colors: const [Color(0xFFF59E0B), Color(0xFFEA580C)],
                  onTap: () {
                    Get.to(() => RejectBirdListScreen());
                  },
                ),

                buildMenuButton(
                  text: "Daily Sales",
                  icon: Icons.bar_chart,
                  colors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                  onTap: () {
                    Get.to(() => FlockSalesViewScreen());
                  },
                ),

                buildMenuButton(
                  text: "Sales Collection",
                  icon: Icons.payments_rounded,
                  colors: const [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                  onTap: () {
                    Get.to(() => SalesCollectionListScreen());
                  },
                ),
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
