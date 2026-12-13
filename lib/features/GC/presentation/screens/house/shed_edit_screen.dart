import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/shed%20info/shed_editable_data.dart';
import 'package:armanhatcheryltd/features/GC/data/models/shed%20info/shed_farms_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ShedEditScreen extends StatefulWidget {
  final int? shedId;
  const ShedEditScreen({super.key, required this.shedId});

  @override
  State<ShedEditScreen> createState() => _ShedEditScreenState();
}

class _ShedEditScreenState extends State<ShedEditScreen> {
  final shedCodeController = TextEditingController();
  final shedCapacityController = TextEditingController();

  final dealerController = TextEditingController();
  final cityController = TextEditingController();
  final districtController = TextEditingController();

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  bool isActive = false;
  bool shedInProgress = false;
  double? curlat;
  double? curlong;
  String address = "Loading...";

  // editable data get show api
  final List<ShedFarmsListModel> farmsList = [];

  ShedFarmsListModel? selectedFarms;
  ShedEditableDataView? item;

  Future<void> _editableDataGetApi(String id) async {
    String url = '${Urls.shedEditDataShow(id)}?agreement_type=gc';
    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final farm = response.responseData['data'];

      // Farm information
      item = ShedEditableDataView.fromJson(farm);
      shedCodeController.text = item!.farmerCode.toString();
      shedCapacityController.text = item!.shedCapacity.toString();

      isActive = item!.status == 1;

      final data = response.responseData;

      for (Map<String, dynamic> fdata in data['data']['farms']) {
        final ModelAll = ShedFarmsListModel.fromJson(fdata);
        farmsList.add(ModelAll);
      }

      selectedFarms = farmsList.firstWhere((farm) => farm.id == item!.farmId);

      dealerController.text = selectedFarms?.clusterName ?? "";
      districtController.text = selectedFarms?.regionName ?? "";
      cityController.text = selectedFarms?.branchName ?? "";

      setState(() {});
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
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _editableDataGetApi(widget.shedId.toString());
    _fetchLocationAndAddress();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back(result: true);
          },
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "House Edit",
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _fromKey,
            child: Column(
              children: [
                const SizedBox(height: 10),

                // farm name list
                DropdownSearch<ShedFarmsListModel>(
                  items: farmsList,
                  itemAsString: (ShedFarmsListModel p) =>
                      p.farmerName.toString(),
                  selectedItem: selectedFarms,
                  onChanged: (ShedFarmsListModel? farm) async {
                    setState(() {
                      selectedFarms = farm;
                      dealerController.text = farm?.clusterName ?? '';
                      districtController.text = farm?.regionName ?? '';
                      cityController.text = farm?.branchName ?? '';
                    });
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Farm Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Farm Name",
                      filled: true,
                      fillColor: Colors.white,

                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),

                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),

                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1.0,
                        ),
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  validator: (ShedFarmsListModel? pur) =>
                      pur == null ? "Please select a dealer name list" : null,
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: shedCodeController,
                  labelText: "House Name",
                  keyboardType: TextInputType.text,

                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                // CustomTextField(
                //   controller: shedCapacityController,
                //   labelText: "Farm Capacity",
                //   keyboardType: TextInputType.number,

                //   filled: true,
                //   fillColor: Colors.white,
                // ),
                // const SizedBox(height: 10),
                CustomTextField(
                  controller: dealerController,
                  labelText: "Branch",
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: cityController,
                  labelText: "District",
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: districtController,
                  labelText: "Zone",

                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),
                // gps button
                curlat != null && curlong != null
                    ? Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.green,
                            size: 20,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Lat: $curlat Long: $curlong",
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      )
                    : Row(
                        children: const [
                          Icon(
                            Icons.location_off,
                            color: Colors.grey,
                            size: 20,
                          ),
                          SizedBox(width: 6),
                          Text(
                            "Check Latitude & Longitude",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Switch(
                      value: isActive,
                      onChanged: (value) {
                        setState(() {
                          isActive = value;
                        });
                      },
                    ),
                    const SizedBox(width: 10),
                    Text(isActive ? "Active" : "Inactive"),
                  ],
                ),

                const SizedBox(height: 10),

                Visibility(
                  // visible: salesshedInProgress == false,
                  // replacement: Center(child: CustomCircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: () async {
                      _flockEntry(widget.shedId.toString());
                    },

                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith<Color>((
                        states,
                      ) {
                        if (states.contains(WidgetState.pressed)) {
                          return Colors.orange;
                        }
                        return const Color(0xFF7F2AFF);
                      }),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      minimumSize: WidgetStateProperty.all(const Size(370, 50)),
                      overlayColor: WidgetStateProperty.all(
                        Colors.white.withOpacity(0.2),
                      ),
                    ),
                    child: const Text(
                      "Update",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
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

  Future<void> _flockEntry(String id) async {
    if (shedInProgress) return;

    shedInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      'agreement_type': "gc",
      'company_id': AuthController.userModel!.companyid,
      'shed_code': shedCodeController.text.trim(),
      'farm_id': selectedFarms?.id,
      "farm_latitude": curlat,
      "farm_longitude": curlong,

      'dealer_id': selectedFarms?.clusterId,
      'branch_id': selectedFarms?.branchId,
      'region_id': selectedFarms?.regionId,

      'status': isActive ? 1 : 0,
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.shedEditApi(id),
      body: requestBody,
      token: AuthController.accessToken,
    );
    if (!mounted) return;
    if (response.isSuccess && response.responseData['success'] == true) {
      Get.back(result: true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Color(0xFF00A8AA),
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
    } else {
      // ignore: use_build_context_synchronously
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
    shedInProgress = false;
    setState(() {});
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  }

  // Combined function: GPS + address
  Future<void> _fetchLocationAndAddress() async {
    try {
      // 1️⃣ GPS permission & service check
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => address = "Please Trun On location");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => address = "Location permission denied");
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        setState(() => address = "Location permission permanently denied");
        return;
      }

      // 2️⃣ Get GPS coordinates
      Position pos = await Geolocator.getCurrentPosition(
        // ignore: deprecated_member_use
        desiredAccuracy: LocationAccuracy.high,
      );

      double lat = pos.latitude;
      double long = pos.longitude;

      setState(() {
        curlat = lat;
        curlong = long;
      });

      // 3️⃣ Fetch address
      List<Placemark> placemarks = await placemarkFromCoordinates(
        curlat!,
        curlong!,
      );

      if (placemarks.isNotEmpty) {
        Placemark first = placemarks.first;
        setState(() {
          address =
              "${first.street ?? ''}, ${first.subLocality ?? ''}, ${first.locality ?? ''}";
        });
      } else {
        setState(() => address = "No address found");
      }
    } catch (e) {
      print("Error fetching location or address: $e");
      // setState(() => address = "Error fetching location");
    }
  }

  /// Clear All Fields
  void clearFields() {
    shedCodeController.clear();
    shedCapacityController.clear();
    cityController.clear();
    districtController.clear();
    selectedFarms = null;
  }

  /// Dispose Controllers
  @override
  void dispose() {
    shedCodeController.dispose();
    shedCapacityController.dispose();

    cityController.dispose();
    districtController.dispose();

    super.dispose();
  }
}
