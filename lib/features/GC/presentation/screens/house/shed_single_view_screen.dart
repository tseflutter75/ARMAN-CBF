import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/shed%20info/shed_single_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ShedSingleViewScreen extends StatefulWidget {
  final int? shedID;

  const ShedSingleViewScreen({super.key, required this.shedID});

  @override
  State<ShedSingleViewScreen> createState() => _ShedSingleViewScreenState();
}

class _ShedSingleViewScreenState extends State<ShedSingleViewScreen> {
  bool dealerInProgress = true;

  ShedSingleViewModel? shed;

  Future<void> _shedSingleViewApi(String id) async {
    dealerInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.shedSingleViewShow(id),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final farm = response.responseData['data'];
      shed = ShedSingleViewModel.fromJson(farm);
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
    _shedSingleViewApi(widget.shedID.toString());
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
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "House Details",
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

      body: ScreenBackground(
        child: dealerInProgress
            ? const Center(child: CircularProgressIndicator())
            : shed == null
            ? const Center(child: Text("shed information not found"))
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _infoField("Farm Name", shed!.farmerName),
                    _infoField("House Name", shed!.farmerCode),

                    // _infoField("Farm Capacity", shed!.shedCapacity.toString()),
                    _infoField("Branch", shed!.clusterName),
                    _infoField("District", shed!.branchName),
                    _infoField("Zone", shed!.regionName),
                    _infoField("Latitude", shed!.farmlat.toString()),
                    _infoField("Longitude", shed!.farmlong.toString()),
                    _infoField(
                      "Status",
                      shed!.status == 1 ? "Active" : "Inactive",
                    ),
                    GestureDetector(
                      onTap: () {
                        // map view...
                        openGoogleMap(
                          currentLat: shed?.farmlat ?? 0.0,
                          currentLng: shed?.farmlong ?? 0.0,
                        );
                      },
                      child: Row(
                        children: [
                          Text("Open Map"),
                          Icon(
                            Icons.location_on,
                            color: Colors.green.shade600,
                            size: 30,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  // Read Only TextField
  Widget _infoField(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: (value == null || value.isEmpty) ? "N/A" : value,
        readOnly: true,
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

  Future<void> openGoogleMap({
    required double currentLat,
    required double currentLng,
  }) async {
    final Uri url = Uri.parse(
      "https://www.google.com/maps/search/?api=1"
      "&query=$currentLng,$currentLat",
    );

    await launchUrl(url, mode: LaunchMode.externalApplication);
  }
}
