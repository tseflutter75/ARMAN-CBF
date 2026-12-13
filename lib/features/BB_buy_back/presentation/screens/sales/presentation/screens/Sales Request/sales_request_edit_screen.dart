import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/daily%20activity%20flock/farm_flock_shed_list.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/daily%20activity%20flock/issu_item_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/sales/data/firmshed_details_sales_model.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class SalesEditRequestScreen extends StatefulWidget {
  const SalesEditRequestScreen({super.key});

  @override
  State<SalesEditRequestScreen> createState() => _SalesEditRequestScreenState();
}

class _SalesEditRequestScreenState extends State<SalesEditRequestScreen> {
  // flock

  final requestDateController = TextEditingController();
  final noOfBirdController = TextEditingController();
  final mortalityController = TextEditingController();
  final rejectController = TextEditingController();
  final salableController = TextEditingController();
  final avgWeightController = TextEditingController();
  final totalWeightController = TextEditingController();
  final addressController = TextEditingController();

  final FocusNode finalFocusNode = FocusNode();
  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  // farm shed flock list api...
  final List<FarmFlockShedListModel> _flockList = [];
  FarmFlockShedListModel? selectedFlock;
  Future<void> _farmshedlistApi() async {
    _flockList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.farmShedFlockListUrl,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final flockData = response.responseData;
      for (Map<String, dynamic> flockJson in flockData['data']) {
        final flockModelall = FarmFlockShedListModel.fromJson(flockJson);
        _flockList.add(flockModelall);
      }
      setState(() {});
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
  }

  // farm shed flock details api...
  List<FeedItemModel> _feeditemList = [];
  FeedItemModel? SelectedFeedItem;

  Future<void> _farmshedDetails(String id) async {
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.farmShedDetailsSalesUrl(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final flockdetailsData = response.responseData;

      final Map<String, dynamic> flockdetailsJson = response.responseData;
      final flockModelall = FirmshedDetailsSalesModel.fromJson(
        flockdetailsJson,
      );

      if (flockdetailsJson["items"] != null) {
        for (Map<String, dynamic> json in flockdetailsData['items']) {
          final model = FeedItemModel.fromJson(json);
          _feeditemList.add(model);
        }
      }

      // totalLiveBirdsController.text = flockModelall.totalLiveBird.toString();
      // totalSoldBirdsController.text = flockModelall.totalSoldBird.toString();
      // balancedBirdsController.text = flockModelall.balanced.toString();

      setState(() {});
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
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _farmshedlistApi();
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
        title: Text(
          "Sales Request Edit",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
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

                // farm shed flock
                DropdownSearch<FarmFlockShedListModel>(
                  items: _flockList,
                  itemAsString: (FarmFlockShedListModel p) =>
                      '${p.farmName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (FarmFlockShedListModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
                    });
                    if (pur != null && pur.id != null) {
                      await _farmshedDetails(pur.id.toString());
                    }
                    FocusScope.of(context).requestFocus(finalFocusNode);
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Farm-Shed-Flock:",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Farm Shed Flock:",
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
                  validator: (FarmFlockShedListModel? pur) =>
                      pur == null ? "Please select a farm shed flock" : null,
                ),
                const SizedBox(height: 10),

                TextFormField(
                  controller: requestDateController,
                  focusNode: finalFocusNode,
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,

                    hintText: "Request Date",
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    labelText: "Request Date",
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
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );

                    if (pickedDate != null) {
                      String formattedDate = DateFormat(
                        'dd-MM-yyyy',
                      ).format(pickedDate);

                      requestDateController.text = formattedDate;
                    }
                  },

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a visit date";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: noOfBirdController,
                  labelText: "No Of Bird",
                  keyboardType: TextInputType.number,
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: mortalityController,
                  labelText: "Mortality",
                  keyboardType: TextInputType.number,
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: rejectController,
                  labelText: "Reject Qty",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: salableController,
                  labelText: "Salable Birds",
                  keyboardType: TextInputType.number,
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: avgWeightController,
                  labelText: "Avg. Weight (kg)",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: totalWeightController,
                  labelText: "Total Weight (kg)",
                  keyboardType: TextInputType.number,
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return "Please select total live birds";
                  //   }
                  //   return null;
                  // },
                ),
                const SizedBox(height: 10),

                /// heath condition
                DropdownSearch<FarmFlockShedListModel>(
                  items: _flockList,
                  itemAsString: (FarmFlockShedListModel p) =>
                      '${p.farmName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (FarmFlockShedListModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
                    });
                    if (pur != null && pur.id != null) {
                      await _farmshedDetails(pur.id.toString());
                    }
                    FocusScope.of(context).requestFocus(finalFocusNode);
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Farm-Shed-Flock:",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Farm Shed Flock:",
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
                  validator: (FarmFlockShedListModel? pur) =>
                      pur == null ? "Please select a farm shed flock" : null,
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: addressController,
                  labelText: "Address",
                  keyboardType: TextInputType.text,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                Visibility(
                  // visible: salesflockEntryInProgress == false,
                  // replacement: Center(child: CustomCircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: () async {
                      if (_fromKey.currentState!.validate()) {
                        bool? confirm = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Confirm Submission"),
                            content: Text("Are you sure you want to submit?"),
                            actions: [
                              TextButton(
                                onPressed: () => Get.back(result: false), // No
                                child: Text(
                                  "No",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 22,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () => Get.back(result: true), // Yes
                                child: Text(
                                  "Yes",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFF8F66DC),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );

                        // 2️⃣ If user pressed No or dismissed dialog, return
                        if (confirm != true) return;

                        // _flockSalesEntry();
                      }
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

  // int getStatusValue(String selectedStatus) {
  //   switch (selectedStatus) {
  //     case "Pending":
  //       return 0;
  //     case "Approved":
  //       return 1;
  //     case "Canceled":
  //       return 2;
  //     case "Draft":
  //       return 3;
  //     default:
  //       return -1;
  //   }
  // }

  // Future<void> _flockSalesEntry() async {
  //   if (salesflockEntryInProgress) return;

  //   salesflockEntryInProgress = true;
  //   setState(() {});

  //   final Map<String, dynamic> requestBody = {
  //     "flock_id": selectedFlock?.id.toString(),
  //     "sales_type": selectedComFar == "Company" ? 1 : 2,
  //     "sales_date": salesDateController.text.trim(),
  //     "total_live_birds": totalLiveBirdsController.text.trim(),
  //     "total_sold_birds": totalSoldBirdsController.text.trim(),
  //     "balanced_birds": balancedBirdsController.text.trim(),
  //     "quantity": quantityController.text.trim(),
  //     "rate": rateController.text.trim(),
  //     "total_weight": totalWeightController.text.trim(),
  //     "total_rate": totalRateController.text.trim(),
  //     "collection_amount": collectionAmountController.text.trim(),
  //     "due_amount": dueAmountController.text.trim(),
  //     "remarks": remarksController.text.trim(),
  //     "status": getStatusValue(selectedStatus!),
  //     "party_id": selectedClient?.clientid,
  //     "bird_condition_id": selectedBirdCondition!.id.toString(),
  //     "customer_mobile": customerMobileController.text.trim(),
  //   };

  //   ApiResponse response = await NetworkCaller.postRequest(
  //     url: Urls.flockSalesEntryUrl,
  //     body: requestBody,
  //     token: AuthController.accessToken,
  //   );

  //   if (response.isSuccess) {
  //     _clearAllControllers();

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         duration: const Duration(seconds: 2),
  //         backgroundColor: Color(0xFF00A8AA),
  //         content: Center(
  //           child: Text(
  //             response.errorMessage,
  //             style: TextStyle(
  //               fontSize: 18,
  //               color: Colors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   } else {
  //     // ignore: use_build_context_synchronously
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         duration: const Duration(seconds: 2),
  //         backgroundColor: Colors.red,
  //         content: Center(
  //           child: Text(
  //             response.errorMessage,
  //             style: TextStyle(
  //               fontSize: 18,
  //               color: Colors.white,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //       ),
  //     );
  //   }
  //   salesflockEntryInProgress = false;
  //   setState(() {});
  // }
}
