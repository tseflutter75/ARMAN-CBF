import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20issue/feed_issue_editable_data_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/feed%20issue/feed_issue_item_list_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class FeedIssueEditScreen extends StatefulWidget {
  final int? issueId;
  const FeedIssueEditScreen({super.key, this.issueId});

  @override
  State<FeedIssueEditScreen> createState() => _FeedIssueEditScreenState();
}

class _FeedIssueEditScreenState extends State<FeedIssueEditScreen> {
  final dateController = TextEditingController();
  final remarksController = TextEditingController();

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  final Map<int, TextEditingController> qtyControllers = {};

  String? dealer;
  String? district;
  String? city;
  bool isFirstLoad = true;

  bool feedissueInProgresss = false;
  FeedIssueEditModel? feedIssue;
  final List<FeedIssueEditModel> farmsList = [];
  FeedIssueEditModel? selectedFlocks;

  Future<void> feedIssueEditableDataApi(String id) async {
    feedissueInProgresss = true;
    setState(() {});

    farmsList.clear();
    itemList.clear();
    newSelectedItemList.clear();

    for (final controller in qtyControllers.values) {
      controller.dispose();
    }
    qtyControllers.clear();

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.feedIssueEditDataShow(id),
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData['data'];

      feedIssue = FeedIssueEditModel.fromJson(data);

      // Date Auto Fill
      dateController.text = getDateTime(feedIssue!.saleDate);

      // Remarks Auto Fill
      remarksController.text = feedIssue!.remarks ?? '';

      // Flocks Dropdown
      final farms = feedIssue!.flocks;

      farmsList.addAll(farms);

      // Existing Selected Flock
      final partyId = data['issue']['party_id'];

      if (partyId != null) {
        selectedFlocks = farmsList.cast<FeedIssueEditModel?>().firstWhere(
          (e) => e?.flockId == int.tryParse(partyId.toString()),
          orElse: () => null,
        );
      }

      if (selectedFlocks != null) {
        dealer = selectedFlocks!.farmerName;
        district = selectedFlocks!.regionName;
        city = selectedFlocks!.branchName;
        // Branch ID from Selected Flock
        final branchId = selectedFlocks!.branchId;

        if (branchId != null) {
          await _feedIssueItemListApi(branchId.toString());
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

    feedissueInProgresss = false;
    setState(() {});
  }

  // Feed item list.............................
  bool feedissueItemListInProgresss = false;
  FeedIssueItemListModel? selectedItems;
  final List<FeedIssueItemListModel> itemList = [];
  final List<FeedIssueItemListModel> newSelectedItemList = [];
  Future<void> _feedIssueItemListApi(String id) async {
    feedissueItemListInProgresss = true;
    setState(() {});

    itemList.clear();
    newSelectedItemList.clear();

    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.feedIssueItemByBranch(id),
      token: AuthController.accessToken,
    );
    if (!mounted) return;
    if (response.isSuccess && response.responseData['success'] == true) {
      final Data = response.responseData;

      for (Map<String, dynamic> fdata in Data['items']) {
        final ModelAll = FeedIssueItemListModel.fromJson(fdata);
        itemList.add(ModelAll);
      }

      // Existing Issue Items Auto Fill
      if (isFirstLoad) {
        final existingItems = feedIssue!.issueItems;

        for (final oldItem in existingItems) {
          final matchedItem = itemList
              .cast<FeedIssueItemListModel?>()
              .firstWhere((e) => e?.id == oldItem.itemId, orElse: () => null);

          if (matchedItem != null) {
            final selectedItem = FeedIssueItemListModel(
              id: matchedItem.id,
              itemId: matchedItem.id,
              itemName: matchedItem.itemName,
              itemCode: matchedItem.itemCode,
              groupName: matchedItem.groupName,
              brandName: matchedItem.brandName,
              maxUnitRate: matchedItem.maxUnitRate,
            );

            newSelectedItemList.add(selectedItem);

            qtyControllers[matchedItem.id!] = TextEditingController(
              text: oldItem.quantity ?? '',
            );
          }
        }
        isFirstLoad = false;
      }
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
    feedissueItemListInProgresss = false;
    setState(() {});
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    feedIssueEditableDataApi(widget.issueId.toString());
  }

  @override
  Widget build(BuildContext context) {
    print("count: ${farmsList.length}");
    print(
      "first: ${farmsList.isNotEmpty ? farmsList.first.farmerName : 'empty'}",
    );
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
              "Feed Issue Edit",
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
                    // farm name list
                    DropdownSearch<FeedIssueEditModel>(
                      items: farmsList,
                      itemAsString: (FeedIssueEditModel p) =>
                          '${p.farmerName ?? ''} (${p.farmerCode ?? ''})  (${p.flockNo ?? ''})',
                      selectedItem: selectedFlocks,
                      onChanged: (FeedIssueEditModel? farm) async {
                        if (farm == null) return;

                        for (final c in qtyControllers.values) {
                          c.dispose();
                        }
                        qtyControllers.clear();
                        setState(() {
                          selectedFlocks = farm;
                          dealer = farm?.clusterName ?? "";
                          district = farm?.regionName ?? "";
                          city = farm?.branchName ?? "";
                          selectedItems = null; // purono selected item reset
                          newSelectedItemList.clear();
                          itemList.clear();
                        });
                        _feedIssueItemListApi(farm!.branchId.toString());
                      },
                      popupProps: PopupProps.menu(
                        showSearchBox: true,
                        searchFieldProps: TextFieldProps(
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            labelText: "Dealer-Farm-Batch",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),

                        showSelectedItems: false,
                      ),
                      dropdownDecoratorProps: DropDownDecoratorProps(
                        dropdownSearchDecoration: InputDecoration(
                          labelText: "Dealer-Farm-Batch",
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
                      validator: (FeedIssueEditModel? pur) =>
                          pur == null ? "Please select a farm name list" : null,
                    ),
                    const SizedBox(height: 10),

                    TextFormField(
                      controller: dateController,
                      // focusNode: finalFocusNode,
                      readOnly: true,
                      decoration: InputDecoration(
                        isDense: true,

                        hintText: "Feed Issue Date",
                        suffixIcon: const Icon(Icons.calendar_today_outlined),
                        labelText: "Feed Issue Date",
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

                    // Auto-filled (read-only) info
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(children: [SizedBox(width: 6)]),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _infoTile('Branch', dealer ?? "Branch Name"),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _infoTile('Zone', district ?? "Zone Name"),
                              _infoTile('District', city ?? "District Name"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // =======================  Feed Issue Details ===================================
              Row(
                children: [
                  const Text(
                    'Feed Issue Details',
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

              DropdownSearch<FeedIssueItemListModel>(
                items: itemList,

                itemAsString: (FeedIssueItemListModel item) =>
                    item.itemName ?? '',

                selectedItem: selectedItems,

                onChanged: (FeedIssueItemListModel? selected) {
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

    if (selectedFlocks == null) {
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
    if (feedissueInProgresss) return;
    if (!_validateForm()) return;

    feedissueInProgresss = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "agreement_type": "gc",
      "flock_id": selectedFlocks?.flockId,
      "branch_id": selectedFlocks?.branchId,
      "farmer_id": selectedFlocks?.farmerId,
      "region_id": selectedFlocks?.regionId,
      "cluster_id": selectedFlocks?.clusterId,
      "sale_date": formatDate(dateController.text.trim()),
      "branch_name": selectedFlocks?.branchName,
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
      url: Urls.feedIssueEditApi(widget.issueId.toString()),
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
    feedissueInProgresss = false;
    setState(() {});
  }

  Future<void> _onApprove() async {
    if (feedissueInProgresss) return;
    if (!_validateForm()) return;

    feedissueInProgresss = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "agreement_type": "gc",
      "flock_id": selectedFlocks?.flockId,
      "branch_id": selectedFlocks?.branchId,
      "farmer_id": selectedFlocks?.farmerId,
      "region_id": selectedFlocks?.regionId,
      "cluster_id": selectedFlocks?.clusterId,
      "sale_date": formatDate(dateController.text.trim()),
      "branch_name": selectedFlocks?.branchName,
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
      url: Urls.feedIssueEditApi(widget.issueId.toString()),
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
    feedissueInProgresss = false;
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
