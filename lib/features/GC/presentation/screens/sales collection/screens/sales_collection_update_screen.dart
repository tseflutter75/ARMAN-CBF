import 'dart:io';
import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/data_model/sales_collection_create_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/data_model/sales_collection_editable_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';

class SalesCollectionUpdateScreen extends StatefulWidget {
  final int? id;
  const SalesCollectionUpdateScreen({super.key, this.id});

  @override
  State<SalesCollectionUpdateScreen> createState() =>
      _SalesCollectionUpdateScreenState();
}

class _SalesCollectionUpdateScreenState
    extends State<SalesCollectionUpdateScreen> {
  // Controllers
  final _collectiondateController = TextEditingController();
  final _amountController = TextEditingController();
  final _branchNameController = TextEditingController();
  final _remarksController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final List<String> collectionModes = ['cash', 'bank'];
  String? selectedCollectionMode;
  bool saleCollectionEntryInProgress = false;

  bool salesCollectionInProgress = false;

  // flock sales create
  final List<SalesCollectionCreateModel> _flockList = [];
  SalesCollectionCreateModel? selectedFlock;
  final List<SalesCollectionCreateModel> _clientNameList = [];
  SalesCollectionCreateModel? selectedClient;
  final List<SalesCollectionCreateModel> _bankNameList = [];
  SalesCollectionCreateModel? selectedBank;

  SalesCollectionEditableDataModel? editableData;

  Future<void> _salesCollectionEditableApi(String id) async {
    salesCollectionInProgress = true;
    setState(() {});

    _flockList.clear();
    _clientNameList.clear();
    _bankNameList.clear();

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.salesCollectionEditableData(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final data = response.responseData['data'];

      // Editable collection data
      editableData = SalesCollectionEditableDataModel.fromJson(data['data']);

      // auto data
      _amountController.text = editableData?.collectionAmount.toString() ?? "0";
      _collectiondateController.text = getDate(editableData?.collectionDate);
      _remarksController.text = editableData?.remarks.toString() ?? "";
      _branchNameController.text = editableData?.branchName.toString() ?? "";
      selectedCollectionMode = editableData?.collectionMode == 1
          ? 'bank'
          : 'cash';

      // Flock List
      for (Map<String, dynamic> flockJson in data['flocks']) {
        final flockModel = SalesCollectionCreateModel.fromJson(flockJson);
        _flockList.add(flockModel);
      }

      // Party List
      for (Map<String, dynamic> clientJson in data['parties']) {
        final clientModel = SalesCollectionCreateModel.fromJson(clientJson);
        _clientNameList.add(clientModel);
      }

      // Bank List
      for (Map<String, dynamic> bankJson in data['bankInfos']) {
        final bankModel = SalesCollectionCreateModel.fromJson(bankJson);
        _bankNameList.add(bankModel);
      }

      selectedFlock = _flockList.firstWhereOrNull(
        (item) => item.id == editableData!.flockId,
      );

      selectedClient = _clientNameList.firstWhereOrNull(
        (item) => item.id == editableData!.customerId,
      );

      selectedBank = _bankNameList.firstWhereOrNull(
        (item) => item.id == editableData!.bankId,
      );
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

    salesCollectionInProgress = false;
    setState(() {});
  }

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _salesCollectionEditableApi(widget.id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Sales Collection Edit",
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
          padding: const EdgeInsets.all(12),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                /// start
                // dealer farm batch
                DropdownSearch<SalesCollectionCreateModel>(
                  items: _flockList,
                  itemAsString: (SalesCollectionCreateModel p) =>
                      '${p.farmerName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (SalesCollectionCreateModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
                      selectedClient = null;
                    });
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
                  validator: (SalesCollectionCreateModel? pur) =>
                      pur == null ? "Please select a dealer shed batch" : null,
                ),

                const SizedBox(height: 10),

                // Customer name
                DropdownSearch<SalesCollectionCreateModel>(
                  items: _clientNameList,
                  itemAsString: (SalesCollectionCreateModel p) =>
                      p.partyName.toString(),
                  selectedItem: selectedClient,
                  onChanged: (SalesCollectionCreateModel? pur) {
                    setState(() {
                      selectedClient = pur;
                    });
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
                ),
                const SizedBox(height: 10),

                // collection date
                TextFormField(
                  controller: _collectiondateController,
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,

                    hintText: "Collection Date",
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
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

                      _collectiondateController.text = formattedDate;
                    }
                  },

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a collection date";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: _amountController,
                  labelText: "Collection Amount",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a collection amount";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // collection mood
                DropdownButtonFormField<String>(
                  value: selectedCollectionMode,
                  items: collectionModes
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCollectionMode = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'collection mode is required' : null,
                  decoration: InputDecoration(
                    labelText: 'Collection Mode',
                    isDense: true,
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

                if (selectedCollectionMode == 'bank')
                  const SizedBox(height: 12),

                if (selectedCollectionMode == 'bank') ...[
                  // if mood bank
                  DropdownSearch<SalesCollectionCreateModel>(
                    items: _bankNameList,
                    itemAsString: (SalesCollectionCreateModel p) =>
                        p.bankName.toString(),
                    selectedItem: selectedBank,
                    onChanged: (SalesCollectionCreateModel? pur) async {
                      setState(() {
                        selectedBank = pur;
                      });
                    },
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          labelText: "Bank Name",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      showSelectedItems: false,
                    ),
                    dropdownDecoratorProps: DropDownDecoratorProps(
                      dropdownSearchDecoration: InputDecoration(
                        labelText: "Bank Name",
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
                    validator: (SalesCollectionCreateModel? pur) =>
                        pur == null ? "Please select a bank name" : null,
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    controller: _branchNameController,
                    labelText: "Branch Name",
                    keyboardType: TextInputType.text,
                    filled: true,
                    fillColor: Colors.white,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please select a branch name";
                      }
                      return null;
                    },
                  ),
                ],
                SizedBox(height: 10),
                CustomTextField(
                  controller: _remarksController,
                  labelText: "Remarks",
                  keyboardType: TextInputType.text,
                  filled: true,
                  fillColor: Colors.white,
                ),

                SizedBox(height: 10),

                // submit button
                Visibility(
                  visible: saleCollectionEntryInProgress == false,
                  replacement: Center(child: CustomCircularProgressIndicator()),
                  child: FilledButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        _collectionEntry(widget.id.toString());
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
                          borderRadius: BorderRadius.circular(12),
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
      // bottomNavigationBar: CustomBottomNavigationBar(currentIndex: 2),
    );
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  }

  Future<void> _collectionEntry(String id) async {
    if (saleCollectionEntryInProgress) return;

    saleCollectionEntryInProgress = true;

    setState(() {});

    final Map<String, dynamic> requestBody = {
      'flock_id': selectedFlock!.id,
      'master_batch_id': selectedFlock!.masterBatchId,
      'farm_id': selectedFlock!.farmId,
      'shed_id': selectedFlock!.farmerInfoId,
      'bank_id': selectedCollectionMode == 'bank' ? selectedBank!.bankid : null,
      'branch_name': selectedCollectionMode == 'bank'
          ? _branchNameController.text
          : null,
      'customer_id': selectedClient!.partyId,
      'collection_date': formatDate(_collectiondateController.text.trim()),
      'collection_amount': _amountController.text.trim(),
      'collection_mode': selectedCollectionMode == 'bank' ? 1 : 2,
      'remarks': _remarksController.text.trim(),
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.salesCollectionUpdateApi(id),
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData["success"] == true) {
      // clearText();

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
    saleCollectionEntryInProgress = false;
    setState(() {});
  }

  void clearText() {
    _collectiondateController.clear();
    _amountController.clear();
    _remarksController.clear();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    _collectiondateController.dispose();
    _amountController.dispose();
    _remarksController.dispose();
  }
}
