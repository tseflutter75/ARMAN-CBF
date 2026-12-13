import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/issu_item_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/data/daily_sales_flock_editable_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/data/firmshed_details_sales_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/data/flock_sales_create_model.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FlockSalesUpdateScreen extends StatefulWidget {
  final int? iD;
  const FlockSalesUpdateScreen({super.key, this.iD});

  @override
  State<FlockSalesUpdateScreen> createState() => _FlockSalesUpdateScreenState();
}

class _FlockSalesUpdateScreenState extends State<FlockSalesUpdateScreen> {
  // flock

  final businessUnitController = TextEditingController();
  final salesDateController = TextEditingController();
  final customerMobileController = TextEditingController();
  final totalLiveBirdsController = TextEditingController();
  final totalSoldBirdsController = TextEditingController();
  final balancedBirdsController = TextEditingController();
  final quantityController = TextEditingController();
  final totalWeightController = TextEditingController();
  final rateController = TextEditingController();
  final totalRateController = TextEditingController();
  final collectionAmountController = TextEditingController();
  final dueAmountController = TextEditingController();
  final remarksController = TextEditingController();
  final FocusNode finalFocusNode = FocusNode();

  bool salesflockEntryInProgress = false;

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  bool flockInProgress = false;

  String? selectedStatus;
  final List<String> statusList = ["Pending", "Approved", "Canceled", "Draft"];

  String? selectedComFar;
  final List<String> companyfarmerList = ["Company", "Farmer"];

  // flock sales create
  final List<DailyFlockSalesCreateModel> _flockList = [];
  DailyFlockSalesCreateModel? selectedFlock;
  final List<DailyFlockSalesCreateModel> _birdconditionList = [];
  DailyFlockSalesCreateModel? selectedBirdCondition;
  final List<DailyFlockSalesCreateModel> _clientNameList = [];
  DailyFlockSalesCreateModel? selectedClient;

  Future<void> dailyFlockSalesEditApi(String id) async {
    salesflockEntryInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.salesFlockEditableData(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final data = response.responseData;
      final editable = DailySalesEditModel.fromJson(data);

      // Clear previous dropdown data
      _flockList.clear();
      // _birdconditionList.clear();
      _clientNameList.clear();

      // Flock dropdown
      for (var json in data['flocks'] ?? []) {
        _flockList.add(DailyFlockSalesCreateModel.fromJson(json));
      }

      // Health condition dropdown
      // for (var json in data['healthConditions'] ?? []) {
      //   _birdconditionList.add(DailyFlockSalesCreateModel.fromJson(json));
      // }

      // Party dropdown
      for (var json in data['partys'] ?? []) {
        _clientNameList.add(DailyFlockSalesCreateModel.fromJson(json));
      }

      // Controller auto fill
      salesDateController.text = editable.salesDate ?? '';
      customerMobileController.text = editable.customerMobile ?? '';

      totalLiveBirdsController.text = editable.totalLiveBirds?.toString() ?? '';

      totalSoldBirdsController.text = editable.totalSoldBirds?.toString() ?? '';

      balancedBirdsController.text = editable.balancedBirds?.toString() ?? '';

      quantityController.text = editable.quantity?.toString() ?? '';
      totalWeightController.text = editable.totalWeight?.toString() ?? '';
      rateController.text = editable.rate?.toString() ?? '';
      totalRateController.text = editable.totalRate?.toString() ?? '';

      collectionAmountController.text =
          editable.collectionAmount?.toString() ?? '';

      dueAmountController.text = editable.dueAmount?.toString() ?? '';
      remarksController.text = editable.remarks ?? '';
      selectedComFar = editable.salesType == 1 ? "Company" : "Farmer";

      // Flock auto select
      selectedFlock = _flockList.cast<DailyFlockSalesCreateModel?>().firstWhere(
        (item) => item?.flockId == editable.flockId,
        orElse: () => null,
      );

      // Health condition auto select
      // selectedBirdCondition = _birdconditionList
      //     .cast<DailyFlockSalesCreateModel?>()
      //     .firstWhere(
      //       (item) => item?.birdConditionId == editable.birdConditionId,
      //       orElse: () => null,
      //     );

      // Party auto select
      selectedClient = _clientNameList
          .cast<DailyFlockSalesCreateModel?>()
          .firstWhere(
            (item) => item?.customerId == editable.partyId,
            orElse: () => null,
          );

      selectedStatus = editable.status == 0 ? "Pending" : "Approved";

      // Selected flock details load
      if (selectedFlock != null) {
        await _farmshedDetails(selectedFlock!.flockId.toString());
      }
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

    salesflockEntryInProgress = false;
    setState(() {});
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

      totalLiveBirdsController.text = flockModelall.totalLiveBird.toString();
      totalSoldBirdsController.text = flockModelall.totalSoldBird.toString();
      balancedBirdsController.text = flockModelall.balanced.toString();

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

  void _calculateAllValues() {
    final double weight = double.tryParse(totalWeightController.text) ?? 0.0;
    final double rate = double.tryParse(rateController.text) ?? 0.0;
    final double collect =
        double.tryParse(collectionAmountController.text) ?? 0.0;

    // ১. মোট রেট হিসাব (Weight * Rate)
    final double totalRate = weight * rate;

    if (totalRate > 0) {
      totalRateController.text = totalRate.toStringAsFixed(2);

      // ২. ডিউ হিসাব (Total Rate - Collection)
      // সবসময় মেইন টোটাল রেট থেকে কালেকশন বিয়োগ হবে
      final double due = totalRate - collect;
      dueAmountController.text = due.toStringAsFixed(2);
    } else {
      // ওয়েট বা রেট না থাকলে সব খালি হয়ে যাবে
      totalRateController.text = '';
      dueAmountController.text = '';
    }
  }

  String getStatusFromApi(int? statusValue) {
    switch (statusValue) {
      case 0:
        return "Pending";
      case 1:
        return "Approved";
      case 2:
        return "Canceled";
      case 3:
        return "Draft";
      default:
        return "Pending"; // কোনো মিল না পেলে ডিফল্ট হিসেবে Pending দেখাবে
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    dailyFlockSalesEditApi(widget.iD.toString());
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
              "Batch Sales Edit",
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
                // farm shed flock
                DropdownSearch<DailyFlockSalesCreateModel>(
                  items: _flockList,
                  itemAsString: (DailyFlockSalesCreateModel p) =>
                      '${p.farmerName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (DailyFlockSalesCreateModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
                    });
                    if (pur != null && pur.flockId != null) {
                      await _farmshedDetails(pur.flockId.toString());
                    }
                    FocusScope.of(context).requestFocus(finalFocusNode);
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Dealer-Farm-Batch:",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Dealer-Farm-Batch:",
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
                  validator: (DailyFlockSalesCreateModel? pur) =>
                      pur == null ? "Please select a dealer farm batch" : null,
                ),

                const SizedBox(height: 10),
                TextFormField(
                  controller: salesDateController,
                  focusNode: finalFocusNode,
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,

                    hintText: "Sales Date",
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    labelText: "Sales Date",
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

                      salesDateController.text = formattedDate;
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

                // sales type
                DropdownSearch<String>(
                  items: companyfarmerList,
                  selectedItem: selectedComFar,
                  onChanged: (String? value) {
                    setState(() {
                      selectedComFar = value;
                    });
                  },
                  popupProps: const PopupProps.menu(
                    showSearchBox: false,
                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Sales Type *",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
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
                  validator: (String? value) =>
                      value == null ? "Please select an option" : null,
                ),

                const SizedBox(height: 10),

                // bird condition
                // DropdownSearch<DailyFlockSalesCreateModel>(
                //   items: _birdconditionList,
                //   itemAsString: (DailyFlockSalesCreateModel p) =>
                //       p.lookupValue.toString(),
                //   selectedItem: selectedBirdCondition,
                //   onChanged: (DailyFlockSalesCreateModel? pur) {
                //     setState(() {
                //       selectedBirdCondition = pur;
                //     });
                //   },
                //   popupProps: PopupProps.menu(
                //     showSearchBox: true,
                //     searchFieldProps: TextFieldProps(
                //       decoration: InputDecoration(
                //         prefixIcon: const Icon(Icons.search),
                //         labelText: "Bird Condition *",
                //         border: OutlineInputBorder(
                //           borderRadius: BorderRadius.circular(12),
                //         ),
                //       ),
                //     ),

                //     showSelectedItems: false,
                //   ),
                //   dropdownDecoratorProps: DropDownDecoratorProps(
                //     // v5 এ সরাসরি decoration দিতে হবে না, বরং
                //     dropdownSearchDecoration: InputDecoration(
                //       labelText: "Bird Condition *",
                //       filled: true,
                //       fillColor: Colors.white,

                //       contentPadding: EdgeInsets.symmetric(
                //         horizontal: 12,
                //         vertical: 10,
                //       ),

                //       enabledBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8),
                //         borderSide: BorderSide(
                //           color: Colors.grey.shade300,
                //           width: 1.0,
                //         ),
                //       ),

                //       focusedBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8),
                //         borderSide: BorderSide(
                //           color: Colors.grey.shade300,
                //           width: 1.0,
                //         ),
                //       ),

                //       disabledBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8),
                //         borderSide: BorderSide(
                //           color: Colors.grey.shade300,
                //           width: 1.0,
                //         ),
                //       ),

                //       border: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8),
                //       ),
                //     ),
                //   ),
                //   validator: (DailyFlockSalesCreateModel? pur) =>
                //       pur == null ? "Please select a bird condition" : null,
                // ),

                // const SizedBox(height: 10),

                // CUSTOMER NAME
                DropdownSearch<DailyFlockSalesCreateModel>(
                  items: _clientNameList,
                  itemAsString: (DailyFlockSalesCreateModel p) =>
                      p.customerName.toString(),
                  selectedItem: selectedClient,
                  onChanged: (DailyFlockSalesCreateModel? pur) {
                    setState(() {
                      selectedClient = pur;
                    });
                    customerMobileController.text = pur!.mobileNo.toString();
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Customer Name:",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    // v5 এ সরাসরি decoration দিতে হবে না, বরং
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Customer Name ",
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
                  validator: (DailyFlockSalesCreateModel? pur) =>
                      pur == null ? "Please select a customer name" : null,
                ),
                const SizedBox(height: 10),

                // CustomTextField(
                //   controller: customerMobileController,
                //   labelText: "Customer Mobile",
                //   keyboardType: TextInputType.number,

                //   filled: true,
                //   fillColor: Colors.white,
                // ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: totalLiveBirdsController,
                        labelText: "Total Live Birds *",
                        keyboardType: TextInputType.number,
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please select total live birds";
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: CustomTextField(
                        controller: totalSoldBirdsController,
                        labelText: "Total Sold Birds",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                        readOnly: true,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: balancedBirdsController,
                        labelText: "Balanced Birds:",
                        keyboardType: TextInputType.number,
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: CustomTextField(
                        controller: quantityController,
                        labelText: "Bird Quantity",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: totalWeightController,
                        labelText: "Total Weight (kg)",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                        onChanged: (value) => _calculateAllValues(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: rateController,
                        labelText: "Rate",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                        onChanged: (value) => _calculateAllValues(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: totalRateController,
                  labelText: "Total Rate",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                  readOnly: true,
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: remarksController,
                  labelText: "Remarks",
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                const SizedBox(height: 10),
                DropdownSearch<String>(
                  items: statusList,
                  selectedItem: selectedStatus,
                  onChanged: (String? value) {
                    setState(() {
                      selectedStatus = value;
                    });
                  },
                  popupProps: const PopupProps.menu(
                    showSearchBox:
                        false, // মাত্র ২টা অপশন তাই সার্চ বক্সের প্রয়োজন নেই
                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Status",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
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
                  validator: (String? value) =>
                      value == null ? "Please select an option" : null,
                ),

                const SizedBox(height: 10),

                Visibility(
                  visible: salesflockEntryInProgress == false,
                  replacement: Center(child: CustomCircularProgressIndicator()),

                  child: FilledButton(
                    onPressed: () async {
                      if (_fromKey.currentState!.validate()) {
                        bool? confirm = await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Confirm Update"),
                            content: Text(
                              "Are you sure you want to update this record?",
                            ),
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
                        _flockSalesUpdateApi();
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

  int getStatusValue(String selectedStatus) {
    switch (selectedStatus) {
      case "Pending":
        return 0;
      case "Approved":
        return 1;
      case "Canceled":
        return 2;
      case "Draft":
        return 3;
      default:
        return -1;
    }
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  }

  Future<void> _flockSalesUpdateApi() async {
    if (salesflockEntryInProgress) return;

    salesflockEntryInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "flock_id": selectedFlock?.flockId.toString(),
      "shed_id": selectedFlock?.farmerId.toString(),
      "farm_id": selectedFlock?.farmId.toString(),
      "sales_type": selectedComFar == "Company" ? 1 : 2,
      "sales_date": formatDate(salesDateController.text.trim()),
      "total_live_birds": totalLiveBirdsController.text.trim(),
      "total_sold_birds": totalSoldBirdsController.text.trim(),
      "balanced_birds": balancedBirdsController.text.trim(),
      "quantity": quantityController.text.trim(),
      "rate": double.tryParse(rateController.text.trim()),
      "total_weight": double.tryParse(totalWeightController.text.trim()),
      "total_rate": double.tryParse(totalRateController.text.trim()),
      "remarks": remarksController.text.trim(),
      "status": getStatusValue(selectedStatus!),
      "party_id": selectedClient?.customerId,
      "customer_name": selectedClient?.customerName,
      // "bird_condition_id": selectedBirdCondition!.birdConditionId.toString(),
      "customer_mobile": customerMobileController.text.trim(),
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.salesFlockUpdateUrl(widget.iD!.toString()),
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      _clearAllControllers();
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
    salesflockEntryInProgress = false;
    setState(() {});
  }

  void _clearAllControllersForFarmShed() {
    totalLiveBirdsController.clear();
    totalSoldBirdsController.clear();
    balancedBirdsController.clear();
    setState(() {});
  }

  void _clearAllControllers() {
    businessUnitController.clear();
    salesDateController.clear();

    totalLiveBirdsController.clear();
    totalSoldBirdsController.clear();
    balancedBirdsController.clear();
    quantityController.clear();
    totalWeightController.clear();
    rateController.clear();
    totalRateController.clear();
    collectionAmountController.clear();
    dueAmountController.clear();
    remarksController.clear();

    setState(() {});
  }

  @override
  void dispose() {
    businessUnitController.dispose();
    salesDateController.dispose();

    totalLiveBirdsController.dispose();
    totalSoldBirdsController.dispose();
    balancedBirdsController.dispose();
    quantityController.dispose();
    totalWeightController.dispose();
    rateController.dispose();
    totalRateController.dispose();
    collectionAmountController.dispose();
    dueAmountController.dispose();
    remarksController.dispose();
    super.dispose();
  }
}
