import 'package:armanhatcheryltd/features/common/presentation/screens/main_nav_holder.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/sales/presentation/screens/Daily%20Flock%20Sales/flock_sales_view_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SalesViewScreen extends StatefulWidget {
  const SalesViewScreen({super.key});

  @override
  State<SalesViewScreen> createState() => _SalesViewScreenState();
}

class _SalesViewScreenState extends State<SalesViewScreen> {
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
          "Sales",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ScreenBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.15,
              children: [
                buildMenuButton(
                  text: "Daily Sales",
                  icon: Icons.agriculture,
                  colors: const [Color(0xFF12B981), Color(0xFF15803D)],
                  onTap: () {
                    Get.to(() => FlockSalesViewScreen());
                  },
                ),

                // buildMenuButton(
                //   text: "Farm",
                //   icon: Icons.agriculture,
                //   colors: const [Color(0xFF12B981), Color(0xFF15803D)],
                //   onTap: () {
                //     Get.to(() => FarmInfoListScreen());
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
