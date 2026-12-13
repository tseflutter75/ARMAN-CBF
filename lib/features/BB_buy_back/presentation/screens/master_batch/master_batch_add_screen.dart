import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/farm%20batch/doc_type_condition_model.dart';
import 'package:armanhatcheryltd/features/BB_buy_back/data/models/master%20batch/master_batch_create_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MatchBatchAddScreen extends StatefulWidget {
  const MatchBatchAddScreen({super.key});

  @override
  State<MatchBatchAddScreen> createState() => _MatchBatchAddScreenState();
}

class _MatchBatchAddScreenState extends State<MatchBatchAddScreen> {
  final _fromKey = GlobalKey<FormState>();

  final batchOpenDateController = TextEditingController();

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

  List<MasterBatchCreateModel> masterBatchList = [];
  MasterBatchCreateModel? selectedMasterBatch;

  final List<DocTypeConditionModel> agreementList = [];
  DocTypeConditionModel? selectedAgreement;

  Future<void> _batchInfoApi() async {
    batchInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.masterBatchCreateUrl,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final mData = response.responseData['data']['farms'];
      final data = response.responseData['data'];

      // farms Dropdown
      masterBatchList = (mData as List)
          .map((e) => MasterBatchCreateModel.fromJson(e))
          .toList();

      // Agreement Dropdown
      final agreements = data['docks'] ?? [];

      for (Map<String, dynamic> item in agreements) {
        agreementList.add(DocTypeConditionModel.fromJson(item));
      }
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
  //////////////////////////////////////////////////////////////////////

  bool batchInOPProgress = false;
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
          "Master Batch Add",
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
                DropdownSearch<MasterBatchCreateModel>(
                  items: masterBatchList,
                  itemAsString: (MasterBatchCreateModel item) =>
                      item.farmerName ?? '',

                  selectedItem: selectedMasterBatch,

                  onChanged: (MasterBatchCreateModel? value) {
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

                  validator: (MasterBatchCreateModel? value) =>
                      value == null ? "Please select dealer name" : null,
                ),
                const SizedBox(height: 10),

                // Agreement Type
                DropdownSearch<DocTypeConditionModel>(
                  items: agreementList,
                  itemAsString: (DocTypeConditionModel p) => p.docType ?? '',
                  selectedItem: selectedAgreement,
                  onChanged: (DocTypeConditionModel? value) {
                    setState(() {
                      selectedAgreement = value;
                    });
                    if (value != null) {
                      docConditionApi(value.id.toString());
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
                  validator: (DocTypeConditionModel? value) =>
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

                ////////////////////////////////////////////////////////////////////////////////////////////////
                const SizedBox(height: 15),

                LayoutBuilder(
                  builder: (context, constraints) {
                    final fieldWidth = (constraints.maxWidth - 30) / 2;

                    return Wrap(
                      spacing: 20,
                      runSpacing: 10,
                      children: [
                        const Text(
                          "Agreement                           ",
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
                          ),
                        ),

                        SizedBox(width: fieldWidth, child: Text("  ")),

                        // Profit Percentage From
                        SizedBox(
                          width: fieldWidth,
                          child: CustomTextField(
                            controller: profitPercentageFromController,
                            labelText: "Profit Percentage From",
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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
                            readOnly: true,
                            filled: true,
                            fillColor: Color(0xFFEEF3F6),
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

  Future<void> _batchEntry() async {
    if (batchInProgress) return;

    batchInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      'farm_id': selectedMasterBatch?.id,
      'open_date': batchOpenDateController.text,
      'batch_no': batchNoController.text,
      'no_of_doc': int.tryParse(noOfDocController.text) ?? 0,
      "cf_standard_id": selectedAgreement?.id,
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

    ApiResponse response = await NetworkCaller.postRequest(
      url: Urls.masterBatchEntryUrl,
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      clearFields();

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
      String errorMessage =
          response.responseData?['message'] ?? 'Something went wrong';

      final errors = response.responseData?['errors'];

      if (errors != null && errors is Map) {
        errors.forEach((key, value) {
          if (value is List) {
            errorMessage += '\n${value.join('\n')}';
          } else {
            errorMessage += '\n$value';
          }
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 2),
          backgroundColor: Colors.red,
          content: Center(
            child: Text(
              errorMessage,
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
