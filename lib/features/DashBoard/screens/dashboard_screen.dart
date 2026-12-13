import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/feed%20issue/feed_issue_farms_list_model.dart';
import 'package:armanhatcheryltd/features/DashBoard/screens/open_master_batch_details_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/auth/presentation/screens/login_screen.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/DashBoard/screens/no_of_batch_oepn_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DealerWiseStatus extends StatefulWidget {
  const DealerWiseStatus({super.key});

  @override
  State<DealerWiseStatus> createState() => _DealerWiseStatusState();
}

class _DealerWiseStatusState extends State<DealerWiseStatus> {
  int openMasterBatch = 0;
  int noOfBatchOpen = 0;
  int totalReceivedBirds = 0;
  int boxMortality = 0;
  double boxMortalityPer = 0.0;
  int mortality = 0;
  double mortalityPer = 0.0;
  int liveBirdsInStock = 0;
  double liveBirdsPer = 0.0;
  int rejectQty = 0;
  double rejectOtyPer = 0.0;
  int salesQty = 0;

  final formatter = NumberFormat('#,##0');

  bool feedissueInProgresss = false;
  final List<FeedIssueFarmsListModel> farmsList = [];

  Future<void> _dealerWiseReportApi() async {
    feedissueInProgresss = true;
    setState(() {});

    farmsList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.dealerWiseStatusUrl,
      token: AuthController.accessToken,
    );
    if (!mounted) return;
    if (response.isSuccess && response.responseData['success'] == true) {
      final Data = response.responseData;

      openMasterBatch = int.tryParse(Data['open_master_batch'].toString()) ?? 0;
      noOfBatchOpen = int.tryParse(Data['no_of_batch_open'].toString()) ?? 0;

      totalReceivedBirds =
          int.tryParse(Data['total_received_birds'].toString()) ?? 0;

      boxMortality = int.tryParse(Data['box_mortality'].toString()) ?? 0;

      boxMortalityPer =
          double.tryParse(Data['box_mortality_percentage'].toString()) ?? 0.0;

      mortality = int.tryParse(Data['mortality'].toString()) ?? 0;

      mortalityPer =
          double.tryParse(Data['mortality_percentage'].toString()) ?? 0.0;

      liveBirdsInStock =
          int.tryParse(Data['live_birds_in_stock'].toString()) ?? 0;

      liveBirdsPer =
          double.tryParse(Data['live_birds_percentage'].toString()) ?? 0.0;

      salesQty = int.tryParse(Data['sales_qty'].toString()) ?? 0;
      rejectQty = int.tryParse(Data['reject_qty'].toString()) ?? 0;
      rejectOtyPer =
          double.tryParse(Data['reject_qty_percentage'].toString()) ?? 0.0;
    } else {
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
    feedissueInProgresss = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _dealerWiseReportApi();
  }

  Future<void> _signOut() async {
    await AuthController.clearUserData();
    Get.offAll(() => LoginScreen());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Today's Position",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: GestureDetector(
              onTap: () {
                _signOut();
              },
              child: Icon(Icons.logout, color: Colors.red),
            ),
          ),
        ],
      ),
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(() => OpenMasterBatchScreen());
                  },
                  child: _reportItem(
                    title: "Open Master Batch",
                    value: formatter.format(openMasterBatch),
                    icon: Icons.folder_open_outlined,
                    color: const Color(0xFFDC2626),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    Get.to(() => DealerWiseLiveBirdsScreen());
                  },
                  child: _reportItem(
                    title: "No Of Batch Open",
                    value: formatter.format(noOfBatchOpen),
                    icon: Icons.inventory_2_outlined,
                    color: const Color(0xFF2563EB),
                  ),
                ),
                _reportItem(
                  title: "Total Received Birds",
                  value: formatter.format(totalReceivedBirds),
                  icon: Icons.pets,
                  color: const Color(0xFF16A34A),
                ),
                _reportItem(
                  title: "Box Mortality",
                  value: formatter.format(boxMortality),
                  percent: "${boxMortalityPer.toStringAsFixed(2)}%",
                  icon: Icons.warning_amber_rounded,
                  color: const Color(0xFFF59E0B),
                ),
                _reportItem(
                  title: "Mortality",
                  value: formatter.format(mortality),
                  percent: "${mortalityPer.toStringAsFixed(2)}%",
                  icon: Icons.trending_down,
                  color: const Color(0xFFDC2626),
                ),

                _reportItem(
                  title: "Reject Birds",
                  value: formatter.format(rejectQty),
                  percent: "${rejectOtyPer.toStringAsFixed(2)}%",
                  icon: Icons.block,
                  color: const Color(0xFF7C3AED), // purple
                ),
                _reportItem(
                  title: "Sold Qty",
                  value: formatter.format(salesQty),
                  icon: Icons.shopping_cart_outlined,
                  color: const Color(0xFF0EA5E9), // sky blue
                ),

                _reportItem(
                  title: "Live Birds In Stock",
                  value: formatter.format(liveBirdsInStock),
                  icon: Icons.pets_outlined,
                  color: const Color(0xFF0D9488),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _reportItem({
  required String title,
  required String value,
  String? percent,
  required IconData icon,
  required Color color,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.15),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // colored accent strip
            Container(width: 5, color: color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [color.withOpacity(0.85), color],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF374151),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        title == "Live Birds In Stock"
                            ? Text(
                                    value,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: color,
                                    ),
                                  )
                                  .animate(
                                    onPlay: (controller) =>
                                        controller.repeat(reverse: true),
                                  )
                                  .fade(
                                    duration: 800.ms,
                                    curve: Curves.easeInOut,
                                  )
                            : Text(
                                value,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: color,
                                ),
                              ),

                        if (percent != null) ...[
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              percent,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: color,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
