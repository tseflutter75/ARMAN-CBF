import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20Receive/feed_Receive_editable_data_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20receive/feee_receive_master_batch_list_model.dart';

import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FeedReceiveEditScreen extends StatefulWidget {
  final int? ReceiveId;
  const FeedReceiveEditScreen({super.key, this.ReceiveId});

  @override
  State<FeedReceiveEditScreen> createState() => _FeedReceiveEditScreenState();
}

class _FeedReceiveEditScreenState extends State<FeedReceiveEditScreen> {
  final dateController = TextEditingController();
  final remarksController = TextEditingController();

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  final Map<int, TextEditingController> qtyControllers = {};

  bool feedReceiveInProgresss = false;

  final List<CreateMasterBatchListModel> masterBatchList = [];
  CreateMasterBatchListModel? selectedMaster;

  FeedReceiveEditModel? feedReceive;

  final List<FeedReceiveEditModel> itemList = [];
  final List<FeedReceiveEditModel> newSelectedItemList = [];

  FeedReceiveEditModel? selectedItems;

  Future<void> FeedReceiveEditableDataApi(String id) async {
    feedReceiveInProgresss = true;
    setState(() {});

    // Clear previous data
    masterBatchList.clear();
    itemList.clear();
    newSelectedItemList.clear();

    selectedMaster = null;
    selectedItems = null;

    // Dispose previous controllers
    for (final controller in qtyControllers.values) {
      controller.dispose();
    }
    qtyControllers.clear();

    try {
      ApiResponse response = await NetworkCaller.getRequest(
        url: Urls.feedReceiveEditDataShow(id),
        token: AuthController.accessToken,
      );

      if (!mounted) return;

      if (response.isSuccess && response.responseData['success'] == true) {
        final data = response.responseData['data'];

        feedReceive = FeedReceiveEditModel.fromJson(data);

        // Date Auto Fill
        dateController.text = getDateTime(feedReceive!.saleDate);

        // Remarks Auto Fill
        remarksController.text = feedReceive!.remarks ?? '';

        // ================= Master Batch Dropdown =================

        masterBatchList.addAll(feedReceive!.masterBatches);

        // Master Batch Auto Select
        final masterId = feedReceive!.masterId;

        if (masterId != null) {
          selectedMaster = masterBatchList.firstWhere(
            (e) => e.id == masterId,
            orElse: () => CreateMasterBatchListModel(),
          );

          // If no match found
          if (selectedMaster!.id == null) {
            selectedMaster = null;
          }
        }

        // ================= Items Dropdown =================

        itemList.addAll(feedReceive!.items);

        // ================= Existing Receive Items =================

        final existingItems = feedReceive!.receiveItems;

        for (final oldItem in existingItems) {
          final matchedItem = itemList.cast<FeedReceiveEditModel?>().firstWhere(
            (e) => e?.id == oldItem.itemId,
            orElse: () => null,
          );

          if (matchedItem != null) {
            final selectedItem = FeedReceiveEditModel(
              id: matchedItem.id,
              itemId: matchedItem.id,
              itemName: matchedItem.itemName,
              itemCode: matchedItem.itemCode,
              groupId: matchedItem.groupId,
              groupName: matchedItem.groupName,
              brandId: matchedItem.brandId,
              brandName: matchedItem.brandName,
              quantity: oldItem.quantity,
            );

            newSelectedItemList.add(selectedItem);

            // Quantity Controller Auto Fill
            qtyControllers[matchedItem.id!] = TextEditingController(
              text: oldItem.quantity ?? '',
            );
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.red,
            content: Text(response.errorMessage),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        feedReceiveInProgresss = false;
        setState(() {});
      }
    }
  }

  @override
  void initState() {
    super.initState();

    FeedReceiveEditableDataApi(widget.ReceiveId.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Feed Receive Edit",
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
        child: Form(
          key: _fromKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFDCE6E6)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // // master batch
                    DropdownSearch<CreateMasterBatchListModel>(
                      items: masterBatchList,

                      itemAsString: (CreateMasterBatchListModel p) =>
                          "${p.farmerName} (${p.farmerCode})",

                      selectedItem: selectedMaster,

                      onChanged: (CreateMasterBatchListModel? farm) async {
                        setState(() {
                          selectedMaster = farm;

                          // Previous selected items clear
                          newSelectedItemList.clear();
                          selectedItems = null;
                        });

                        if (farm != null) {
                          // Selected Master Batch ID
                          int masterBatchId = farm.id!;
                          print('Selected Master Batch ID: $masterBatchId');
                        }
                      },

                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        searchFieldProps: TextFieldProps(
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            labelText: "Master Batch",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        showSelectedItems: false,
                      ),

                      dropdownDecoratorProps: DropDownDecoratorProps(
                        dropdownSearchDecoration: InputDecoration(
                          labelText: "Master Batch",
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
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),

                      validator: (CreateMasterBatchListModel? pur) =>
                          pur == null ? "Please select a master batch" : null,
                    ),
                    const SizedBox(height: 10),

                    TextFormField(
                      controller: dateController,
                      // focusNode: finalFocusNode,
                      readOnly: true,
                      decoration: InputDecoration(
                        isDense: true,

                        hintText: "Feed Receive Date",
                        suffixIcon: const Icon(Icons.calendar_today_outlined),
                        labelText: "Feed Receive Date",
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

                          dateController.text = formattedDate;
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

                    CustomTextField(
                      controller: remarksController,
                      labelText: 'Remarks',
                      keyboardType: TextInputType.text,
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // =======================  Feed Receive Details ===================================
              Row(
                children: [
                  const Text(
                    'Feed Receive Details',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),

                  CircleAvatar(
                    radius: 11,
                    backgroundColor: const Color(0xFFD5ECE9),
                    child: Text(
                      '${newSelectedItemList.length}',
                      style: const TextStyle(fontSize: 12, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              DropdownSearch<FeedReceiveEditModel>(
                items: itemList,

                itemAsString: (FeedReceiveEditModel item) =>
                    item.itemName ?? '',

                selectedItem: selectedItems,

                onChanged: (FeedReceiveEditModel? selected) {
                  if (selected == null) return;

                  // Duplicate Check
                  final alreadyAdded = newSelectedItemList.any(
                    (e) => e.id == selected.id,
                  );

                  if (alreadyAdded) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('This item is already added'),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    newSelectedItemList.add(selected);

                    // Create separate controller for each item
                    qtyControllers[selected.id!] = TextEditingController();

                    selectedItems = null;
                  });
                },

                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  showSelectedItems: false,
                  searchFieldProps: TextFieldProps(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Search Item",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    hintText: '--Select Item--',
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Select kora item gulor box (ekta er por ekta)
              // Selected Item Boxes
              for (final item in newSelectedItemList)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFDCE6E6)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.itemName ?? '',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                // Text(
                                //   'Code(${item.itemCode ?? ''})   Group(${item.groupName ?? ''}) ',
                                //   maxLines: 2,
                                //   style: const TextStyle(
                                //     fontSize: 12,
                                //     color: Colors.black87,
                                //   ),
                                // ),
                              ],
                            ),
                          ),

                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE3F1EF),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  "Feed",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    newSelectedItemList.remove(item);

                                    // Controller dispose
                                    qtyControllers[item.id!]?.dispose();
                                    qtyControllers.remove(item.id);
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE3F1EF),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.delete_forever,
                                    color: Colors.red,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Quantity Input
                      CustomTextField(
                        controller: qtyControllers[item.id!]!,
                        labelText: 'Enter Quantity (Bag)',
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "enter quantity";
                          }

                          return null;
                        },
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  ///
  bool _validateForm() {
    if (!_fromKey.currentState!.validate()) {
      return false;
    }

    if (selectedMaster == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a flock'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    if (newSelectedItemList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one item'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    return true;
  }

  Widget _infoTile(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color.fromARGB(255, 78, 0, 109),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  // ---------- Bottom bar: Save + Approve ----------
  Widget _buildBottomBar() {
    final hasItems = itemList.isNotEmpty;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFDCE6E6))),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: hasItems ? _onSave : null,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 102, 158, 109),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Save'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: OutlinedButton(
                    onPressed: hasItems ? _onApprove : null,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 102, 158, 109),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Approve'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String getDateTime(String? date) {
    if (date == null || date.isEmpty) return '';

    try {
      return DateFormat('dd-MM-yyyy').format(DateTime.parse(date));
    } catch (e) {
      return '';
    }
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('yyyy-MM-dd').format(parsedDate);
  }

  Future<void> _onSave() async {
    if (feedReceiveInProgresss) return;
    if (!_validateForm()) return;

    feedReceiveInProgresss = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "farm_id": selectedMaster?.farmId,

      "sale_date": formatDate(dateController.text.trim()),
      'agreement_type': "gc",
      "remarks": remarksController.text,
      "status": 3,

      "items": newSelectedItemList.map((item) {
        return {
          "item_id": item.id,
          "quantity": int.tryParse(qtyControllers[item.id]?.text ?? '0') ?? 0,
        };
      }).toList(),
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.feedReceiveEditApi(widget.ReceiveId.toString()),
      body: requestBody,
      token: AuthController.accessToken,
    );
    if (!mounted) return;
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
    feedReceiveInProgresss = false;
    setState(() {});
  }

  Future<void> _onApprove() async {
    if (feedReceiveInProgresss) return;
    if (!_validateForm()) return;

    feedReceiveInProgresss = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      // "branch_id": selectedFlocks?.branchId,
      // "cluster_id": selectedFlocks?.id,
      "farm_id": selectedMaster?.farmId,
      'agreement_type': "gc",
      "sale_date": formatDate(dateController.text.trim()),
      // "branch_name": selectedFlocks?.branchName,
      "remarks": remarksController.text,
      "status": 1,
      "items": newSelectedItemList.map((item) {
        return {
          "item_id": item.id,
          "quantity": int.tryParse(qtyControllers[item.id]?.text ?? '0') ?? 0,
        };
      }).toList(),
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.feedReceiveEditApi(widget.ReceiveId.toString()),
      body: requestBody,
      token: AuthController.accessToken,
    );
    if (!mounted) return;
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
    feedReceiveInProgresss = false;
    setState(() {});
  }

  /// Dispose Controllers
  @override
  void dispose() {
    remarksController.dispose();
    dateController.dispose();

    for (final controller in qtyControllers.values) {
      controller.dispose();
    }

    qtyControllers.clear();

    super.dispose();
  }
}
