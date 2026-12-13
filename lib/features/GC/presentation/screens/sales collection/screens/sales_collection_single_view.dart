import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/data_model/sales_collection_single_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SalesCollectionSingleViewScreen extends StatefulWidget {
  final int? flockId;
  const SalesCollectionSingleViewScreen({super.key, this.flockId});

  @override
  State<SalesCollectionSingleViewScreen> createState() =>
      _SalesCollectionSingleViewScreenState();
}

class _SalesCollectionSingleViewScreenState
    extends State<SalesCollectionSingleViewScreen> {
  bool saleflockInProgress = false;
  SalesCollectionSingleViewModel? item;

  Future<void> _getSalesCollectionSingleApi() async {
    saleflockInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.salesCollectionSingleViewApi(widget.flockId.toString()),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final responseData = response.responseData;
      final data = responseData['data'];

      if (data != null) {
        item = SalesCollectionSingleViewModel.fromJson(
          Map<String, dynamic>.from(data),
        );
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
                  fontSize: 18,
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
      saleflockInProgress = false;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    _getSalesCollectionSingleApi();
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
              "Sales Collection Details",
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
                        int crossAxisCount = 4;
                        if (constraints.maxWidth < 600) {
                          crossAxisCount = 1;
                        } else if (constraints.maxWidth < 900) {
                          crossAxisCount = 2;
                        }

                        double itemWidth =
                            (constraints.maxWidth - (crossAxisCount - 1) * 16) /
                            crossAxisCount;

                        return Wrap(
                          spacing: 16.0,
                          runSpacing: 16.0,
                          children: [
                            _buildReadOnlyField(
                              'Dealer Farm Batch',
                              "${item!.farmerName} (${item!.farmerCode}) (${item!.flockNo})",
                              itemWidth,
                            ),
                            _buildReadOnlyField(
                              'Customer Name:',
                              item!.partyName.toString(),
                              itemWidth,
                            ),
                            _buildReadOnlyField(
                              'Collection Date',
                              getDate(item!.collectionDate.toString()),
                              itemWidth,
                            ),

                            _buildReadOnlyField(
                              'Collection Mode',
                              item!.collectionMode == 1 ? "bank" : "cash",
                              itemWidth,
                            ),
                            if (item!.collectionMode == 1)
                              _buildReadOnlyField(
                                'Bank Name',
                                item!.bankName.toString(),
                                itemWidth,
                              ),

                            _buildReadOnlyField(
                              'Collection Amount:',
                              item!.collectionAmount.toString(),
                              itemWidth,
                            ),
                            _buildReadOnlyField(
                              'Remarks',
                              item!.remarks.toString(),
                              itemWidth,
                            ),
                          ],
                        );
                      },
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
    );
  }

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  Widget _buildReadOnlyField(
    String label,
    String value,
    double width, {
    int maxLines = 1,
  }) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F5),
              border: Border.all(color: const Color(0xFFEEF3F6)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value.isEmpty ? '-' : value,
              maxLines: maxLines,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
