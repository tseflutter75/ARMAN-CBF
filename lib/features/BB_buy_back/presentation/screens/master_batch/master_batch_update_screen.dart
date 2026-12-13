import 'dart:convert';
import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/farm%20batch/batch_editable_data.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/farm%20batch/doc_type_condition_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/master%20batch/maset_bactch_editable_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MatchBatchEditScreen extends StatefulWidget {
  final int? id;
  const MatchBatchEditScreen({super.key, this.id});

  @override
  State<MatchBatchEditScreen> createState() => _MatchBatchEditScreenState();
}

class _MatchBatchEditScreenState extends State<MatchBatchEditScreen> {
  final _fromKey = GlobalKey<FormState>();

  final batchOpenDateController = TextEditingController();

  final batchCloseDateController = TextEditingController();

  final batchNoController = TextEditingController();
  final noOfDocController = TextEditingController();

  // BB Agreement Controllers

  final TextEditingController feedCostController = TextEditingController();
  final TextEditingController docPriceController = TextEditingController();
  final TextEditingController buyBackPriceController = TextEditingController();

  final TextEditingController marketPriceFromController =
      TextEditingController();
  final TextEditingController marketPriceToController = TextEditingController();
  final TextEditingController farmerWillGetController = TextEditingController();

  final TextEditingController profitPercentageFromController =
      TextEditingController();
  final TextEditingController profitPercentageToController =
      TextEditingController();
  final TextEditingController farmerWillGetPercentageController =
      TextEditingController();

  bool isActive = true;

  bool batchInProgress = false;

  List<MasterBatchEditModel> masterBatchList = [];
  MasterBatchEditModel? items;
  MasterBatchEditModel? selectedMasterBatch;

  bool batchInopProgress = false;
  int? doctypeId;
  String? doctypeName;

  final List<MasterBatchEditModel> agreementList = [];

  MasterBatchEditModel? selectedAgreement;

  Future<void> _masterBatchEditableApi(String id) async {
    batchInProgress = true;
    setState(() {});
    masterBatchList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.masterBatchEditableData(id),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData['data'];
      final dataMaster = MasterBatchEditModel.fromJson(data['masterBatch']);

      // farms
      for (Map<String, dynamic> ddata in data['farms']) {
        final ModelAll = MasterBatchEditModel.fromJson(ddata);
        masterBatchList.add(ModelAll);
      }

      selectedMasterBatch = masterBatchList.firstWhere(
        (farm) => farm.farmsId == dataMaster.farmId,
      );

      // Agreement Dropdown
      final agreements = data['docks'] ?? [];

      for (Map<String, dynamic> item in agreements) {
        agreementList.add(MasterBatchEditModel.fromJson(item));
      }
      selectedAgreement = agreementList.firstWhere(
        (farmer) => farmer.docksID == dataMaster.cfStandardId,
      );

      // await docConditionApi(selectedAgreement!.docksID.toString());

      batchOpenDateController.text = getDate(dataMaster.openDate ?? "");
      batchCloseDateController.text = getDate(dataMaster.closeDate ?? "");
      batchNoController.text = dataMaster.batchNo ?? "";
      noOfDocController.text = dataMaster.noOfDoc.toString();
      isActive = dataMaster.status == 1;

      // BB Fields
      feedCostController.text = dataMaster.feedCost?.toString() ?? '';
      docPriceController.text = dataMaster.docPrice?.toString() ?? '';

      buyBackPriceController.text = dataMaster.buyBackPrice?.toString() ?? '';
      marketPriceFromController.text = dataMaster.fromRate?.toString() ?? '';
      marketPriceToController.text = dataMaster.toRate?.toString() ?? '';
      farmerWillGetController.text = dataMaster.farmerWillGet?.toString() ?? '';

      profitPercentageFromController.text =
          dataMaster.fromProfit?.toString() ?? '';
      profitPercentageToController.text = dataMaster.toProfit?.toString() ?? '';
      farmerWillGetPercentageController.text =
          dataMaster.farmerProfitPer?.toString() ?? '';
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(response.errorMessage),
        ),
      );
    }

    batchInProgress = false;
    setState(() {});
  }

  //////////////////////////////////////

  bool docConditionInProgress = true;
  DocTypeConditionModel? docTypeCondtionItems;

  Future<void> docConditionApi(String id) async {
    docConditionInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.masterBatchTypeConditionUrl(id),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData;

      // Agreement Dropdown
      docTypeCondtionItems = DocTypeConditionModel.fromJson(
        Map<String, dynamic>.from(data['data']),
      );

      setDocConditionValues();
      setState(() {});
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

    docConditionInProgress = false;
    setState(() {});
  }

  void setDocConditionValuesAutoEditable() {
    final data = docTypeCondtionItems;

    if (data == null) return;

    // BB Fields
    feedCostController.text = data.feedCost?.toString() ?? '';
    docPriceController.text = data.docPrice?.toString() ?? '';

    buyBackPriceController.text = data.buyBackPrice?.toString() ?? '';
    marketPriceFromController.text = data.fromRate?.toString() ?? '';
    marketPriceToController.text = data.toRate?.toString() ?? '';
    farmerWillGetController.text = data.farmerWillGet?.toString() ?? '';

    profitPercentageFromController.text = data.fromProfit?.toString() ?? '';
    profitPercentageToController.text = data.toProfit?.toString() ?? '';
    farmerWillGetPercentageController.text =
        data.farmerProfitPer?.toString() ?? '';
  }

  void setDocConditionValues() {
    final data = docTypeCondtionItems;

    if (data == null) return;

    // BB Fields
    feedCostController.text = data.feedCost?.toString() ?? '';
    docPriceController.text = data.docPrice?.toString() ?? '';

    buyBackPriceController.text = data.buyBackPrice?.toString() ?? '';
    marketPriceFromController.text = data.fromRate?.toString() ?? '';
    marketPriceToController.text = data.toRate?.toString() ?? '';
    farmerWillGetController.text = data.farmerWillGet?.toString() ?? '';

    profitPercentageFromController.text = data.fromProfit?.toString() ?? '';
    profitPercentageToController.text = data.toProfit?.toString() ?? '';
    farmerWillGetPercentageController.text =
        data.farmerProfitPer?.toString() ?? '';

    // GC Fields
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _masterBatchEditableApi(widget.id.toString());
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
          "Master Batch Edit",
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
                  // focusNode: finalFocusNode,
                  readOnly: true,
                  decoration: InputDecoration(
                    isDense: true,

                    hintText: "Batch Open Date",
                    suffixIcon: const Icon(Icons.calendar_today_outlined),
                    labelText: "Batch Open Date",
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

                      batchOpenDateController.text = formattedDate;
                    }
                  },

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select a agreement date";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                // Farmer
                // Master Batch Dropdown
                DropdownSearch<MasterBatchEditModel>(
                  items: masterBatchList,
                  itemAsString: (MasterBatchEditModel item) =>
                      item.farmerName ?? '',

                  selectedItem: selectedMasterBatch,

                  onChanged: (MasterBatchEditModel? value) {
                    setState(() {
                      selectedMasterBatch = value;
                    });
                  },

                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Dealer Name",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    showSelectedItems: false,
                  ),

                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Dealer Name",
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

                  validator: (MasterBatchEditModel? value) =>
                      value == null ? "Please select farmer name" : null,
                ),
                const SizedBox(height: 10),

                // Agreement Type
                DropdownSearch<MasterBatchEditModel>(
                  items: agreementList,
                  itemAsString: (MasterBatchEditModel p) => p.docType ?? '',
                  selectedItem: selectedAgreement,
                  onChanged: (MasterBatchEditModel? value) {
                    setState(() {
                      selectedAgreement = value;
                      doctypeName = "";
                    });
                    if (value != null) {
                      docConditionApi(value.docksID.toString());
                    }
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Agreement Type",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Agreement Type",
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
                  validator: (MasterBatchEditModel? value) =>
                      value == null ? "Please select agreement type" : null,
                ),
                const SizedBox(height: 10),

                // Batch No
                CustomTextField(
                  controller: batchNoController,
                  labelText: "Batch No",
                  keyboardType: TextInputType.text,
                  filled: true,
                  fillColor: Colors.white,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter batch no";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: noOfDocController,
                  labelText: "No Of Doc",
                  keyboardType: TextInputType.text,
                  filled: true,
                  fillColor: Colors.white,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter no of doc";
                    }
                    return null;
                  },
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
                    Text(isActive ? "Open" : "Colse"),
                    const SizedBox(width: 10),
                    if (!isActive)
                      Expanded(
                        child: TextFormField(
                          controller: batchCloseDateController,
                          // focusNode: finalFocusNode,
                          readOnly: true,
                          decoration: InputDecoration(
                            isDense: true,

                            hintText: "Batch Close Date",
                            suffixIcon: const Icon(
                              Icons.calendar_today_outlined,
                            ),
                            labelText: "Batch Close Date",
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

                              batchCloseDateController.text = formattedDate;
                            }
                          },

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select a close date";
                            }
                            return null;
                          },
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 15),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final fieldWidth = (constraints.maxWidth - 30) / 2;

                    return Wrap(
                      spacing: 20,
                      runSpacing: 10,
                      children: [
                        const Text(
                          "Agreement                      ",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Feed Cost
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: feedCostController,
                            labelText: "Feed Cost",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        // DOC Price
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: docPriceController,
                            labelText: "DOC Price",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        // Buy Back Price
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: buyBackPriceController,
                            labelText: "Buy Back Price",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                        SizedBox(width: fieldWidth, child: Text("")),

                        // Market Price Range From
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: marketPriceFromController,
                            labelText: "Market Price From",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        // Market Price Range To
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: marketPriceToController,
                            labelText: "Market Price To",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        // Farmer Will Get
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: farmerWillGetController,
                            labelText: "Farmer will get",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        SizedBox(width: fieldWidth, child: Text("")),

                        // Profit Percentage From
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: profitPercentageFromController,
                            labelText: "Profit Percentage From",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        // Profit Percentage To
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: profitPercentageToController,
                            labelText: "Profit Percentage To",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),

                        // Farmer Will Get Percentage
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: farmerWillGetPercentageController,
                            labelText: "Farmer will get (%)",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                const SizedBox(height: 10),
                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton(
                    onPressed: () async {
                      if (_fromKey.currentState!.validate()) {
                        _batchEntry(widget.id.toString());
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

  Future<void> _batchEntry(String id) async {
    if (batchInProgress) return;

    batchInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      'farm_id': selectedMasterBatch?.id,
      'open_date': batchOpenDateController.text,
      'close_date': !isActive ? batchCloseDateController.text : null,
      'batch_no': batchNoController.text,
      'no_of_doc': int.tryParse(noOfDocController.text) ?? 0,
      'status': isActive ? 1 : 0,
      "cf_standard_id": selectedAgreement?.docksID,
      "feed_cost": double.tryParse(feedCostController.text),
      "doc_price": double.tryParse(docPriceController.text),
      "buy_back_price": double.tryParse(buyBackPriceController.text),
      "from_rate": double.tryParse(marketPriceFromController.text),
      "to_rate": double.tryParse(marketPriceToController.text),
      "farmer_will_get": double.tryParse(farmerWillGetController.text),
      "from_profit": double.tryParse(profitPercentageFromController.text),
      "to_profit": double.tryParse(profitPercentageToController.text),
      "farmer_profit_per": double.tryParse(
        farmerWillGetPercentageController.text,
      ),
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.masterBatchUpdateApi(id),
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      clearFields();
      Get.back(result: true);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: const Color(0xFF00A8AA),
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

    batchInProgress = false;
    setState(() {});
  }

  String getDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  /// Clear All Fields
  /// Clear All Fields
  void clearFields() {
    // Common Fields
    batchOpenDateController.clear();

    noOfDocController.clear();
    batchNoController.clear();
    // BB Controllers
    feedCostController.clear();
    docPriceController.clear();
    buyBackPriceController.clear();
    marketPriceFromController.clear();
    marketPriceToController.clear();
    farmerWillGetController.clear();
    profitPercentageFromController.clear();
    profitPercentageToController.clear();
    farmerWillGetPercentageController.clear();

    // Selected Items & Model
    setState(() {
      selectedMasterBatch = null;

      docTypeCondtionItems = null;
    });
  }

  /// Dispose Controllers
  @override
  void dispose() {
    // Common Controllers
    batchOpenDateController.dispose();

    noOfDocController.dispose();
    batchNoController.dispose();

    // BB Controllers
    feedCostController.dispose();
    docPriceController.dispose();
    buyBackPriceController.dispose();
    marketPriceFromController.dispose();
    marketPriceToController.dispose();
    farmerWillGetController.dispose();
    profitPercentageFromController.dispose();
    profitPercentageToController.dispose();
    farmerWillGetPercentageController.dispose();

    super.dispose();
  }
}
