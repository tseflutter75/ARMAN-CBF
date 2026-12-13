import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/data/sales_flock_list_model.dart';
import 'package:flutter/material.dart';

class SalesFlockSingleView extends StatefulWidget {
  final int? flockId;
  const SalesFlockSingleView({super.key, this.flockId});

  @override
  State<SalesFlockSingleView> createState() => _SalesFlockSingleViewState();
}

class _SalesFlockSingleViewState extends State<SalesFlockSingleView> {
  bool saleflockInProgress = false;
  SalesFlockListModel? item;

  Future<void> _getflockSalesSingleApi() async {
    saleflockInProgress = true;
    setState(() {});
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.salesFlockSingleViewUrl(widget.flockId.toString()),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final responseData = response.responseData;
      if (responseData['data'] != null) {
        item = SalesFlockListModel.fromJson(responseData['data']);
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
      saleflockInProgress = false;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    _getflockSalesSingleApi();
  }

  String getStatusValue(int selectedStatus) {
    switch (selectedStatus) {
      case 0:
        return "Pending";
      case 1:
        return "Approved";
      case 2:
        return "Canceled";
      case 3:
        return "Draft";
      default:
        return "Unknown";
    }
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
              "Batch Sales Details",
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

      body: saleflockInProgress
          ? const Center(child: CircularProgressIndicator())
          : item == null
          ? const Center(child: Text("No Data Found"))
          : ScreenBackground(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        double fullWidth = constraints.maxWidth;
                        double halfWidth = (fullWidth - 12) / 2;

                        return Wrap(
                          spacing: 12,
                          runSpacing: 8,
                          children: [
                            // Full width fields
                            _buildReadOnlyField(
                              'Dealer-Farm-Batch',
                              "${item!.farmerName} - ${item!.farmerCode} - ${item!.flockNo}",
                              fullWidth,
                            ),

                            _buildReadOnlyField(
                              'Sales Date',
                              item!.salesDate ?? '-',
                              fullWidth,
                            ),

                            _buildReadOnlyField(
                              'Sales Type',
                              item!.salesType == 1 ? "Company" : "Farmer",
                              fullWidth,
                            ),

                            _buildReadOnlyField(
                              'Customer Name',
                              item!.customerName ?? '-',
                              fullWidth,
                            ),

                            // Two fields in one row
                            _buildReadOnlyField(
                              'Total Live Birds',
                              item!.totalLiveBirds.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Total Sold Birds',
                              item!.totalSoldBirds.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Balanced Birds',
                              item!.balancedBirds.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Bird Quantity',
                              item!.quantity.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Total Weight (kg)',
                              item!.totalWeight.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Rate',
                              item!.rate.toString(),
                              halfWidth,
                            ),

                            // Full width
                            _buildReadOnlyField(
                              'Total Rate',
                              item!.totalRate.toString(),
                              fullWidth,
                            ),

                            _buildReadOnlyField(
                              'Collection Amount',
                              item!.collectionAmount.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Due Amount',
                              item!.dueAmount.toString(),
                              halfWidth,
                            ),

                            _buildReadOnlyField(
                              'Remarks',
                              item!.remarks ?? '-',
                              fullWidth,
                              maxLines: 2,
                            ),

                            _buildReadOnlyField(
                              'Status',
                              getStatusValue(item!.status),
                              fullWidth,
                            ),
                          ],
                        );
                      },
                    ),

                    // LayoutBuilder(
                    //   builder: (context, constraints) {
                    //     int crossAxisCount = 4;
                    //     if (constraints.maxWidth < 600) {
                    //       crossAxisCount = 1;
                    //     } else if (constraints.maxWidth < 900) {
                    //       crossAxisCount = 2;
                    //     }

                    //     double itemWidth =
                    //         (constraints.maxWidth - (crossAxisCount - 1) * 16) /
                    //         crossAxisCount;

                    //     return Wrap(
                    //       spacing: 16.0,
                    //       runSpacing: 16.0,
                    //       children: [
                    //         _buildReadOnlyField(
                    //           'Farmer (Flock No.):',

                    //           "${item!.farmerName} (${item!.farmerCode}) (${item!.flockNo})",
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Sales Type:',
                    //           item!.salesType == 1 ? "Company" : "Farmer",
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Sales Date:',
                    //           item!.salesDate,
                    //           itemWidth,
                    //         ),

                    //         // _buildReadOnlyField(
                    //         //   'Bird Condition:',
                    //         //   item!.birdCondtionName,
                    //         //   itemWidth,
                    //         // ),
                    //         _buildReadOnlyField(
                    //           'Customer Type:',
                    //           "Cash Customer",
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Customer Name:',
                    //           item!.customerName,
                    //           itemWidth,
                    //         ),

                    //         _buildReadOnlyField(
                    //           'Total Live Birds:',
                    //           item!.totalLiveBirds.toString(),
                    //           itemWidth,
                    //         ),

                    //         _buildReadOnlyField(
                    //           'Total Sold Birds:',
                    //           item!.totalSoldBirds.toString(),
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Balanced Birds:',
                    //           item!.balancedBirds.toString(),
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Quantity:',
                    //           item!.quantity.toString(),
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Rate:',
                    //           item!.rate.toString(),
                    //           itemWidth,
                    //         ),

                    //         _buildReadOnlyField(
                    //           'Total Weight (kg):',
                    //           item!.totalWeight.toString(),
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Total Rate:',
                    //           item!.totalRate.toString(),
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Collection Amount:',
                    //           item!.collectionAmount.toString(),
                    //           itemWidth,
                    //         ),
                    //         _buildReadOnlyField(
                    //           'Due Amount:',
                    //           item!.dueAmount.toString(),
                    //           itemWidth,
                    //         ),
                    //       ],
                    //     );
                    //   },
                    // ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildReadOnlyField(
    String label,
    String value,
    double width, {
    int maxLines = 1,
  }) {
    return SizedBox(
      width: width,
      child: TextFormField(
        initialValue: value.isEmpty ? '-' : value,
        readOnly: true,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFF1F3F5),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        style: const TextStyle(fontSize: 14, color: Colors.black87),
      ),
    );
  }
}
