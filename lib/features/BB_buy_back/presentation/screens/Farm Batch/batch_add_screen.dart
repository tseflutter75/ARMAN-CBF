import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/farm%20batch/batch_create_get_farmer_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/farm%20batch/batch_info_create_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BatchAddScreen extends StatefulWidget {
  const BatchAddScreen({super.key});

  @override
  State<BatchAddScreen> createState() => _BatchAddScreenState();
}

class _BatchAddScreenState extends State<BatchAddScreen> {
  final _fromKey = GlobalKey<FormState>();

  final batchOpenDateController = TextEditingController();
  final farmShedController = TextEditingController();
  final batchNoController = TextEditingController();
  final docReceivedDateController = TextEditingController();
  final agreementTypeController = TextEditingController();
  final breedNameController = TextEditingController();
  final hatcheryNameController = TextEditingController();
  final docReceivedQtyController = TextEditingController();
  final boxMortalityController = TextEditingController();
  final startingDocQtyController = TextEditingController();
  final docWeightController = TextEditingController();
  final docConditionController = TextEditingController();
  final remarksController = TextEditingController();

  final batchCloseDateController = TextEditingController();

  bool isActive = true;

  bool batchInProgress = false;

  // 4 Dropdown Lists
  final List<BatchInfoCreateModel> farmerList = [];
  final List<BatchInfoCreateModel> breedsList = [];
  final List<BatchInfoCreateModel> hatcheryList = [];

  // Selected Items
  BatchInfoCreateModel? selectedFarmer;
  BatchInfoCreateModel? selectedBreed;
  BatchInfoCreateModel? selectedHatchery;

  Future<void> _batchInfoApi() async {
    batchInProgress = true;
    setState(() {});

    farmerList.clear();

    breedsList.clear();
    hatcheryList.clear();

    String url = '${Urls.batchInfoCreateUrl}?agreement_type=bb';
    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData['data'];

      final mdata = data['data'];

      // Farmer Dropdown
      final farms = mdata['masterBatchFarmInfo'] ?? [];
      for (Map<String, dynamic> item in farms) {
        farmerList.add(
          BatchInfoCreateModel.fromJson({'masterBatchFarmInfo': item}),
        );
      }

      // Breeds Dropdown
      final breeds = data['breeds'] ?? [];

      for (Map<String, dynamic> item in breeds) {
        breedsList.add(BatchInfoCreateModel.fromJson({'breeds': item}));
      }

      // Hatcheries Dropdown
      final hatcheries = data['hatcheries'] ?? [];

      for (Map<String, dynamic> item in hatcheries) {
        hatcheryList.add(BatchInfoCreateModel.fromJson({'hatcheries': item}));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Text(
            response.errorMessage,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    batchInProgress = false;
    setState(() {});
  }

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  bool batchInGetFarmerProgress = false;
  List<BatchInfoCreateGetFarmerModel> getFARMERList = [];
  BatchInfoCreateGetFarmerModel? selectedGetFarmer;
  Future<void> _batchInfoGetFarmerApi(
    String farmId,
    String masterBatchId,
  ) async {
    batchInGetFarmerProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.batchInfoCreateGetFarmerUrl(farmId, masterBatchId),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final List data = response.responseData['data']['data'];

      getFARMERList = data
          .map((item) => BatchInfoCreateGetFarmerModel.fromJson(item))
          .toList();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Text(
            response.errorMessage,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    batchInGetFarmerProgress = false;
    setState(() {});
  }

  // get next batch no
  String? flockNo;
  bool getNextBatchNoInProgress = false;
  Future<void> _batchInfoGetNextBatchNoApi(
    String farmerId,
    String masterBatchId,
  ) async {
    getNextBatchNoInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.batchInfoCreateGetNextBatchNoUrl(farmerId, masterBatchId),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData['data'];

      flockNo = data['flock_no'];
      batchNoController.text = flockNo.toString();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Text(
            response.errorMessage,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    }

    getNextBatchNoInProgress = false;
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _batchInfoApi();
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
          icon: const Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: const Text(
          "Farm Batch Add",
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

                // Batch Open Date
                TextFormField(
                  controller: batchOpenDateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: "Batch Open Date",
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    labelText: "Batch Open Date",
                    filled: true,
                    fillColor: Color(0xFFEEF3F6),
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
                const SizedBox(height: 10),

                // master batch
                DropdownSearch<BatchInfoCreateModel>(
                  items: farmerList,
                  itemAsString: (BatchInfoCreateModel p) =>
                      '${p.farmerName ?? ''} (${p.batchNo ?? ''})',
                  selectedItem: selectedFarmer,
                  onChanged: (BatchInfoCreateModel? value) {
                    setState(() {
                      selectedFarmer = value;
                      getFARMERList.clear();
                      selectedGetFarmer = null;
                      batchNoController.clear();
                      batchOpenDateController.text = getDate(
                        value!.openDate.toString(),
                      );
                    });
                    if (value != null) {
                      _batchInfoGetFarmerApi(
                        value.farmID.toString(),
                        value.id.toString(),
                      );
                    }
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Dealer Master Batch",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Dealer Master Batch",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                  validator: (BatchInfoCreateModel? value) =>
                      value == null ? "Please select farmer name" : null,
                ),
                const SizedBox(height: 10),

                // Farm Name
                DropdownSearch<BatchInfoCreateGetFarmerModel>(
                  items: getFARMERList,
                  itemAsString: (BatchInfoCreateGetFarmerModel p) =>
                      p.farmerCode.toString(),
                  selectedItem: selectedGetFarmer,
                  onChanged: (BatchInfoCreateGetFarmerModel? value) {
                    setState(() {
                      selectedGetFarmer = value;
                    });
                    if (value != null) {
                      _batchInfoGetNextBatchNoApi(
                        value.id.toString(),
                        selectedFarmer!.id.toString(),
                      );
                    }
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
                      labelText: "Farm Name ",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                  validator: (BatchInfoCreateGetFarmerModel? value) =>
                      value == null ? "Please select farmer name" : null,
                ),
                const SizedBox(height: 10),

                // Batch No
                CustomTextField(
                  controller: batchNoController,
                  labelText: "Batch No",
                  keyboardType: TextInputType.text,
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter batch no";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // DOC Received Date & Time
                TextFormField(
                  controller: docReceivedDateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: "DOC Received Date & Time",
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    labelText: "DOC Received Date & Time",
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
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  onTap: () async {
                    // Select Date
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                    );

                    if (pickedDate == null) return;

                    // Select Time
                    TimeOfDay? pickedTime = await showTimePicker(
                      context: context,
                      initialTime: TimeOfDay.now(),
                    );

                    if (pickedTime == null) return;

                    // Combine Date + Time
                    final DateTime finalDateTime = DateTime(
                      pickedDate.year,
                      pickedDate.month,
                      pickedDate.day,
                      pickedTime.hour,
                      pickedTime.minute,
                    );

                    // Format Date & Time
                    docReceivedDateController.text = DateFormat(
                      'dd-MM-yyyy hh:mm a',
                    ).format(finalDateTime);
                  },
                ),
                const SizedBox(height: 10),

                // Breed Name
                DropdownSearch<BatchInfoCreateModel>(
                  items: breedsList,
                  itemAsString: (BatchInfoCreateModel p) => p.breedName ?? '',
                  selectedItem: selectedBreed,
                  onChanged: (BatchInfoCreateModel? value) {
                    setState(() {
                      selectedBreed = value;
                    });
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Breed Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Breed Name",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Hatchery Name
                DropdownSearch<BatchInfoCreateModel>(
                  items: hatcheryList,
                  itemAsString: (BatchInfoCreateModel p) =>
                      p.hatcheriesName ?? '',
                  selectedItem: selectedHatchery,
                  onChanged: (BatchInfoCreateModel? value) {
                    setState(() {
                      selectedHatchery = value;
                    });
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Hatchery Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Hatchery Name",
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // DOC Received Qty
                CustomTextField(
                  controller: docReceivedQtyController,
                  labelText: "DOC Received Qty",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                  onChanged: (value) => calculateStartingDocQty(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter doc received qty";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Box Mortality
                CustomTextField(
                  controller: boxMortalityController,
                  labelText: "Box Mortality",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                  onChanged: (value) => calculateStartingDocQty(),
                ),
                const SizedBox(height: 10),

                // Starting DOC Qty
                CustomTextField(
                  controller: startingDocQtyController,
                  labelText: "Starting DOC Qty",
                  keyboardType: TextInputType.number,
                  filled: true,
                  readOnly: true,
                  fillColor: Colors.grey.shade300,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter starting doc oty";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // DOC Weight
                CustomTextField(
                  controller: docWeightController,
                  labelText: "DOC Weight",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                // DOC Condition
                CustomTextField(
                  controller: docConditionController,
                  labelText: "DOC Condition",
                  maxLines: 1,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                // Remarks
                CustomTextField(
                  controller: remarksController,
                  labelText: "Remarks",
                  keyboardType: TextInputType.text,
                  minLines: 1,
                  maxLines: 3,
                  filled: true,
                  fillColor: Colors.white,
                ),

                //////////////////////////////////////////////////////////////////////////////////////////////
                SizedBox(height: 20),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    onPressed: () async {
                      if (_fromKey.currentState!.validate()) {
                        _batchEntry();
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
                    ),
                    child: const Text(
                      "Submit",
                      style: TextStyle(
                        fontSize: 22,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int minus(int a, int b) => a - b;

  void calculateStartingDocQty() {
    final received = int.tryParse(docReceivedQtyController.text) ?? 0;
    final mortality = int.tryParse(boxMortalityController.text) ?? 0;

    setState(() {
      startingDocQtyController.text = minus(received, mortality).toString();
    });
  }

  Future<void> _batchEntry() async {
    if (batchInProgress) return;

    batchInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      'agreement_type': "bb",
      "flock_open_date": formatDate(batchOpenDateController.text),
      "master_batch_id": selectedFarmer?.id,
      "farmer_id": selectedGetFarmer?.id,
      "flock_no": batchNoController.text,
      "received_date": formatDateDOC(docReceivedDateController.text),
      "doc_breed_id": selectedBreed?.breedsId,
      "hatchery_id": selectedHatchery?.hatcheriesId,
      "starting_doc_qty": docReceivedQtyController.text,
      "box_mortality": boxMortalityController.text,
      "total_doc_no": startingDocQtyController.text,
      "doc_weight": docWeightController.text,
      "doc_condition": docConditionController.text,
      "remarks": remarksController.text,
    };

    ApiResponse response = await NetworkCaller.postRequest(
      url: Urls.batchEntryUrl,
      body: requestBody,
      token: AuthController.accessToken,
    );
    if (!mounted) return;
    if (response.isSuccess && response.responseData['success'] == true) {
      Get.back(result: true);
      clearFields();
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
    batchInProgress = false;
    setState(() {});
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  }

  String formatDateDOC(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy hh:mm a').parse(date);

    return DateFormat('yyyy-MM-dd HH:mm:ss').format(parsedDate);
  }

  /// Clear All Fields
  void clearFields() {
    // Common Fields
    batchOpenDateController.clear();
    farmShedController.clear();
    batchNoController.clear();
    docReceivedDateController.clear();
    agreementTypeController.clear();
    breedNameController.clear();
    hatcheryNameController.clear();
    docReceivedQtyController.clear();
    boxMortalityController.clear();
    startingDocQtyController.clear();
    docWeightController.clear();
    docConditionController.clear();
    remarksController.clear();

    // Selected Items & Model
    setState(() {
      selectedBreed = null;
      selectedFarmer = null;
      selectedHatchery = null;
    });
  }

  /// Dispose Controllers
  @override
  void dispose() {
    // Common Controllers
    batchOpenDateController.dispose();
    farmShedController.dispose();
    batchNoController.dispose();
    docReceivedDateController.dispose();
    agreementTypeController.dispose();
    breedNameController.dispose();
    hatcheryNameController.dispose();
    docReceivedQtyController.dispose();
    boxMortalityController.dispose();
    startingDocQtyController.dispose();
    docWeightController.dispose();
    docConditionController.dispose();
    remarksController.dispose();

    super.dispose();
  }
}
