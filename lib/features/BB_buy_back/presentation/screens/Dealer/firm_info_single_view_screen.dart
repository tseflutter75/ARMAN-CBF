import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/dealer/farm_info_single_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FarmSingleViewScreen extends StatefulWidget {
  final int? farmID;

  const FarmSingleViewScreen({super.key, required this.farmID});

  @override
  State<FarmSingleViewScreen> createState() => _FarmSingleViewScreenState();
}

class _FarmSingleViewScreenState extends State<FarmSingleViewScreen> {
  bool dealerInProgress = true;

  FarmSingleViewModel? farmer;

  Future<void> _farmSingleViewApi(String id) async {
    dealerInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.farmSingleViewShow(id),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final farm = response.responseData['data'];
      farmer = FarmSingleViewModel.fromJson(farm);
    } else {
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

    dealerInProgress = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _farmSingleViewApi(widget.farmID.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: const Text(
          "Dealer Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),

      body: ScreenBackground(
        child: dealerInProgress
            ? const Center(child: CircularProgressIndicator())
            : farmer == null
            ? const Center(child: Text("Farmer information not found"))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _infoField("Dealer Code", farmer!.farmerCode),
                    _infoField("Dealer Name", farmer!.farmerName),
                    _infoField("Branch", farmer!.clusterName),
                    _infoField("District", farmer!.branchName),
                    _infoField("Zone", farmer!.regionName),
                    _infoField("Address", farmer!.farmsAddress),

                    _infoField(
                      "Status",
                      farmer!.status == 1 ? "Active" : "Inactive",
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy ').format(parsedDate);
  }

  // Read Only TextField
  Widget _infoField(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: (value == null || value.isEmpty) ? "N/A" : value,
        readOnly: true,
        minLines: 1,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Color(0xFFEEF3F6),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 14,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }
}
