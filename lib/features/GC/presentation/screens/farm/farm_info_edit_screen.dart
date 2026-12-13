import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/farm/dealer_list_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/farm/edittable_data_view_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FarmEditScreen extends StatefulWidget {
  final int? farmId;
  const FarmEditScreen({super.key, required this.farmId});

  @override
  State<FarmEditScreen> createState() => _FarmEditScreenState();
}

class _FarmEditScreenState extends State<FarmEditScreen> {
  // flock

  final farmCodeController = TextEditingController();
  final farmNameController = TextEditingController();
  final cityController = TextEditingController();
  final districtController = TextEditingController();
  final addressController = TextEditingController();

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  bool isActive = false;
  bool dealerInProgress = false;
  bool farmInProgress = false;

  // editable data get show api
  FarmEditableDataView? item;
  DealerListModel? selectedDealer;
  List<DealerListModel> dealerList = [];

  Future<void> _editableDataGetApi(String id) async {
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.farmEditDataShow(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final farm = response.responseData['data'];

      // Farm information
      item = FarmEditableDataView.fromJson(farm);
      farmCodeController.text = item!.farmerCode.toString();
      farmNameController.text = item!.farmerName.toString();
      addressController.text = item!.farmsAddress.toString();
      isActive = item!.status == 1;

      final data = response.responseData;
      for (Map<String, dynamic> ddata in data['data']['dealers']) {
        final dearlerModelAll = DealerListModel.fromJson(ddata);
        dealerList.add(dearlerModelAll);
      }

      selectedDealer = dealerList.firstWhere(
        (dealer) => dealer.id == item!.clusterId,
      );
      districtController.text = selectedDealer!.districtName;
      cityController.text = selectedDealer!.cityName;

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

    _editableDataGetApi(widget.farmId.toString());
  }

  @override
  Widget build(BuildContext context) {
    print(item);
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
              "Farm Edit",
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

                CustomTextField(
                  controller: farmCodeController,
                  labelText: "Farm Code",
                  keyboardType: TextInputType.text,

                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: farmNameController,
                  labelText: "Farm Name",
                  keyboardType: TextInputType.text,

                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                // dealer list
                DropdownSearch<DealerListModel>(
                  items: dealerList,
                  itemAsString: (DealerListModel p) => p.dealerName.toString(),
                  selectedItem: selectedDealer,
                  onChanged: (DealerListModel? dealer) async {
                    setState(() {
                      selectedDealer = dealer;
                      districtController.text = dealer?.districtName ?? '';
                      cityController.text = dealer?.cityName ?? '';
                    });
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Branch",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Branch",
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
                  validator: (DealerListModel? pur) =>
                      pur == null ? "Please select a dealer list" : null,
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

                CustomTextField(
                  controller: addressController,
                  labelText: "Address",
                  keyboardType: TextInputType.multiline,
                  minLines: 2,
                  maxLines: 2,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Switch(
                      value: isActive,
                      onChanged: (value) {
                        setState(() {
                          isActive = value;
                          item!.status = value ? 1 : 0;
                        });
                      },
                    ),
                    const SizedBox(width: 10),
                    Text(isActive ? "Active" : "Inactive"),
                  ],
                ),

                const SizedBox(height: 10),

                Visibility(
                  // visible: salesfarmInProgress == false,
                  // replacement: Center(child: CustomCircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: () async {
                      _editFarmApi(widget.farmId.toString());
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

  Future<void> _editFarmApi(String id) async {
    if (farmInProgress) return;

    farmInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      'agreement_type': "gc",
      'company_id': AuthController.userModel!.companyid,
      'farmer_code': farmCodeController.text.trim(),
      'farmer_name': farmNameController.text.trim(),

      'dealer_id': selectedDealer?.id,
      'branch_id': selectedDealer?.cityID,
      'region_id': selectedDealer?.districtID,
      'farms_address': addressController.text.trim(),
      'status': isActive ? 1 : 0,
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.farmEditApi(id),
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData['success'] == true) {
      Get.back(result: true);
      // clearFields();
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
    farmInProgress = false;
    setState(() {});
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  }

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  /// Clear All Fields
  // void clearFields() {
  //   farmCodeController.clear();
  //   farmNameController.clear();
  //   agreementDateController.clear();
  //   cityController.clear();
  //   districtController.clear();
  //   addressController.clear();
  // }

  /// Dispose Controllers
  @override
  void dispose() {
    farmCodeController.dispose();
    farmNameController.dispose();

    cityController.dispose();
    districtController.dispose();
    addressController.dispose();

    super.dispose();
  }
}
