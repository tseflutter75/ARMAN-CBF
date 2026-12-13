import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/farm%20batch/batch_editable_data.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class BatchEditScreen extends StatefulWidget {
  final int? flockId;
  const BatchEditScreen({super.key, this.flockId});

  @override
  State<BatchEditScreen> createState() => _BatchEditScreenState();
}

class _BatchEditScreenState extends State<BatchEditScreen> {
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
  final List<BatchInfoEditListModel> masterfarmerList = [];

  final List<BatchInfoEditListModel> breedsList = [];
  final List<BatchInfoEditListModel> hatcheryList = [];
  List<BatchInfoEditListModel> getFARMERList = [];

  // Selected Items
  BatchInfoEditListModel? selectedMasterFarmer;
  BatchInfoEditListModel? selectedGetFarmer;
  BatchInfoEditListModel? selectedBreed;
  BatchInfoEditListModel? selectedHatchery;

  BatchEditableModel? item;

  Future<void> BatchEditableDataApi(String id) async {
    batchInProgress = true;
    setState(() {});

    masterfarmerList.clear();
    breedsList.clear();
    hatcheryList.clear();

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.batchEditDataShow(id),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData;

      // Farmer Dropdown
      final flockInfo = data['data']['data']['flock'];

      item = BatchEditableModel.fromJson(flockInfo);

      batchOpenDateController.text = item?.flockOpenDate != null
          ? getDate(item!.flockOpenDate.toString())
          : '';

      batchNoController.text = item?.flockNo?.toString() ?? '';

      docReceivedDateController.text = item?.receivedDate != null
          ? getDateTime(item!.receivedDate.toString())
          : '';

      docReceivedQtyController.text = item?.startingDocQty?.toString() ?? '';

      boxMortalityController.text = item?.boxMortality?.toString() ?? '';

      startingDocQtyController.text = item?.totalDocNo?.toString() ?? '';

      docWeightController.text = item?.docWeight?.toString() ?? '';

      docConditionController.text = item?.docCondition?.toString() ?? '';

      remarksController.text = item?.remarks?.toString() ?? '';

      /// farm shed
      final farms = data['data']['data']['farmers'] ?? [];
      masterfarmerList.clear();
      for (var farm in farms) {
        masterfarmerList.add(BatchInfoEditListModel.fromJson(farm));
      }

      // farms
      final getFarmer = data['data']['farms'] ?? [];
      getFARMERList.clear();
      for (var ag in getFarmer) {
        getFARMERList.add(BatchInfoEditListModel.fromJson(ag));
      }

      // Breeds Dropdown
      final breeds = data['data']['breeds'] ?? [];
      for (Map<String, dynamic> item in breeds) {
        breedsList.add(BatchInfoEditListModel.fromJson(item));
      }

      // Hatcheries Dropdown
      final hatcheries = data['data']['hatcheries'] ?? [];

      for (Map<String, dynamic> item in hatcheries) {
        hatcheryList.add(BatchInfoEditListModel.fromJson(item));
      }

      /// auto data edit
      selectedMasterFarmer = masterfarmerList.firstWhere(
        (farmer) => farmer.id == item!.masterBatchId,
      );

      selectedGetFarmer = getFARMERList.firstWhere(
        (farmer) => farmer.famrsIDD == item!.farmerId,
      );

      selectedBreed = breedsList.firstWhereOrNull(
        (b) => b.breedsId == item!.docBreedId,
      );

      selectedHatchery = hatcheryList.firstWhereOrNull(
        (h) => h.hatcheriesId == item!.hatcheryId,
      );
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

  bool batchInGetFarmerProgress = false;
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
          .map((item) => BatchInfoEditListModel.fromJson(item))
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
  Future<void> _batchInfoGetNextBatchNoEditApi(
    String farmerId,
    String masterBatchId,
  ) async {
    getNextBatchNoInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.batchInfoCreateGetNextBatchNoEditUrl(farmerId, masterBatchId),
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
    BatchEditableDataApi(widget.flockId.toString());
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
          "Farm Batch Edit",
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
                DropdownSearch<BatchInfoEditListModel>(
                  items: masterfarmerList,
                  itemAsString: (BatchInfoEditListModel p) =>
                      '${p.farmerName ?? ''} (${p.batchNo ?? ''})',
                  selectedItem: selectedMasterFarmer,
                  onChanged: (BatchInfoEditListModel? value) {
                    setState(() {
                      selectedMasterFarmer = value;
                      getFARMERList.clear();
                      selectedGetFarmer = null;
                      batchNoController.clear();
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
                  validator: (BatchInfoEditListModel? value) =>
                      value == null ? "Please select farmer name" : null,
                ),
                const SizedBox(height: 10),

                // Farm Name
                DropdownSearch<BatchInfoEditListModel>(
                  items: getFARMERList,
                  itemAsString: (BatchInfoEditListModel p) =>
                      p.farmerCode.toString(),
                  selectedItem: selectedGetFarmer,
                  onChanged: (BatchInfoEditListModel? value) {
                    setState(() {
                      selectedGetFarmer = value;
                    });
                    if (value != null) {
                      _batchInfoGetNextBatchNoEditApi(
                        value.id.toString(),
                        selectedMasterFarmer!.id.toString(),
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
                  validator: (BatchInfoEditListModel? value) =>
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
                DropdownSearch<BatchInfoEditListModel>(
                  items: breedsList,
                  itemAsString: (BatchInfoEditListModel p) => p.breedName ?? '',
                  selectedItem: selectedBreed,
                  onChanged: (BatchInfoEditListModel? value) {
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
                DropdownSearch<BatchInfoEditListModel>(
                  items: hatcheryList,
                  itemAsString: (BatchInfoEditListModel p) =>
                      p.hatcheriesName ?? '',
                  selectedItem: selectedHatchery,
                  onChanged: (BatchInfoEditListModel? value) {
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
                  maxLines: 2,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                // Remarks
                CustomTextField(
                  controller: remarksController,
                  labelText: "Remarks",
                  keyboardType: TextInputType.text,
                  maxLines: 3,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 20),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    onPressed: () async {
                      if (_fromKey.currentState!.validate()) {
                        _batchUpdate(widget.flockId.toString());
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
                      "Update",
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

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  String getDateTime(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateTime.parse(date).toLocal();

    return DateFormat('dd-MM-yyyy hh:mm a').format(parsedDate);
  }

  Future<void> _batchUpdate(String id) async {
    if (batchInProgress) return;

    batchInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      'agreement_type': "bb",
      "flock_open_date": formatDate(batchOpenDateController.text),
      "master_batch_id": selectedMasterFarmer?.id,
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

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.batchEditApi(id),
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

    setState(() {
      selectedBreed = null;
      selectedMasterFarmer = null;
      selectedHatchery = null;
    });
  }

  /// Dispose Controllers
  @override
  void dispose() {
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
