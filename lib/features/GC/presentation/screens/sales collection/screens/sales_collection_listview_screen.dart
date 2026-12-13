import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/data_model/_sales_collection_drop_dwon_filter_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/data_model/sales_collection_list_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/screens/sales_collection_single_view.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/screens/sales_collection_update_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales%20collection/screens/sales_collection_entry_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class SalesCollectionListScreen extends StatefulWidget {
  const SalesCollectionListScreen({super.key});

  @override
  State<SalesCollectionListScreen> createState() =>
      _SalesCollectionListScreenState();
}

class _SalesCollectionListScreenState extends State<SalesCollectionListScreen> {
  final TextEditingController _fromDateController = TextEditingController();
  final TextEditingController _toDateController = TextEditingController();

  int? currentPage;
  int? lastPage;
  int? fromIndex; // API er "from"

  bool saleFlockListInProgress = false;
  bool deleteMasterInProgress = false;
  bool multiSelectInProgress = false;
  bool salesCollectionInProgress = false;
  List<int> isSelectedIds = [];

  final List<SalesCollectionListModel> _salesCollectionList = [];

  final List<SalesCollectionDropDwonModel> _salesCollectionListFlockList = [];
  SalesCollectionDropDwonModel? selectedCollection;
  final List<SalesCollectionDropDwonModel> dropdownSalesCollectionList = [];

  Future<void> _salesCollectionListApi({
    int page = 1,
    String? name,
    String? fromDate,
    String? toDate,
  }) async {
    salesCollectionInProgress = true;
    setState(() {});

    String url = '${Urls.salesCollectionListUrl}?page=$page';

    if (name != null) {
      url += '&master_batch_id=$name';
    }
    if (fromDate != null && fromDate.isNotEmpty) {
      url += '&from_date=$fromDate';
    }
    if (toDate != null && toDate.isNotEmpty) {
      url += '&to_date=$toDate';
    }

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData['data'];
      final pagi = data['datas'];

      currentPage = pagi['current_page'];
      lastPage = pagi['last_page'];
      fromIndex = pagi['from'];

      _salesCollectionList.clear();

      for (var item in data['datas']['data'] ?? []) {
        _salesCollectionList.add(SalesCollectionListModel.fromJson(item));
      }

      // for drop dwon flock
      for (var item in data['masterBatches'] ?? []) {
        _salesCollectionListFlockList.add(
          SalesCollectionDropDwonModel.fromJson(item),
        );
      }

      if (name == null && dropdownSalesCollectionList.isEmpty) {
        dropdownSalesCollectionList.addAll(_salesCollectionListFlockList);
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(response.errorMessage),
        ),
      );
    }

    if (mounted) {
      salesCollectionInProgress = false;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    _toDateController.text = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _salesCollectionListApi();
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
              "Sales Collection List",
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
        child: RefreshIndicator(
          onRefresh: () async {
            _salesCollectionList.clear();
            _salesCollectionListFlockList.clear();
            dropdownSalesCollectionList.clear();
            selectedCollection = null;
            isSelectedIds.clear();
            await _salesCollectionListApi(page: currentPage ?? 1);
          },
          child: Column(
            children: [
              // button
              Padding(
                padding: EdgeInsets.only(
                  left:
                      MediaQuery.of(context).size.width * 0.5, // screen-er 50%
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        final res = await Get.to(
                          () => SalesCollectionEntryScreen(),
                        );
                        if (res == true) {
                          await _salesCollectionListApi();
                        }
                      },

                      child: Container(
                        height: 40,
                        width: 75,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(
                                0.1,
                              ), // Soft shadow color
                              spreadRadius: 2, // How far the shadow spreads
                              blurRadius: 4, // How soft the shadow looks
                              offset: const Offset(
                                0,
                                4,
                              ), // Shifts shadow down (X, Y) to look raised
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(1.5),

                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Center(
                            child: Text(
                              "Add",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () async {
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
                        _multiSelectApi();
                        await _salesCollectionListApi();

                        if (mounted) {
                          await _salesCollectionListApi(page: currentPage ?? 1);
                        }
                      },
                      child: Container(
                        height: 40,
                        width: 75,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(
                                0.1,
                              ), // Soft shadow color
                              spreadRadius: 2, // How far the shadow spreads
                              blurRadius: 4, // How soft the shadow looks
                              offset: const Offset(
                                0,
                                4,
                              ), // Shifts shadow down (X, Y) to look raised
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(1.5),

                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Center(
                            child: Text(
                              "Send",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),
              // dealer farm batch
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: DropdownSearch<SalesCollectionDropDwonModel>(
                  items: dropdownSalesCollectionList,
                  itemAsString: (SalesCollectionDropDwonModel p) =>
                      '${p.farmerName ?? ''}  - ${p.flockNo ?? ''}',
                  selectedItem: selectedCollection,
                  onChanged: (SalesCollectionDropDwonModel? pur) async {
                    setState(() {
                      selectedCollection = pur;
                    });
                    await _salesCollectionListApi(name: pur!.id.toString());
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Search Master Batch",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Search Master Batch",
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
                  validator: (SalesCollectionDropDwonModel? pur) =>
                      pur == null ? "Please select a dealer shed batch" : null,
                ),
              ),
              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.only(left: 12, right: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _fromDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          isDense: true,

                          hintText: "From Date",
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
                              'yyyy-MM-dd',
                            ).format(pickedDate);

                            _fromDateController.text = formattedDate;

                            _salesCollectionListApi(
                              fromDate: _fromDateController.text,
                              toDate: _toDateController.text,
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: TextFormField(
                        controller: _toDateController,
                        readOnly: true,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: "To Date",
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
                          final now = DateTime.now();
                          final today = DateTime(now.year, now.month, now.day);
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: today,
                            firstDate: DateTime(2020),
                            lastDate: today,
                          );

                          if (pickedDate != null) {
                            String formattedDate = DateFormat(
                              'yyyy-MM-dd',
                            ).format(pickedDate);

                            _toDateController.text = formattedDate;

                            _salesCollectionListApi(
                              fromDate: _fromDateController.text,
                              toDate: _toDateController.text,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),

              ///////////////////////////////////////////////////////////////////////////////////
              const SizedBox(height: 10),
              // Table Headers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Date",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Dealer-Farm-Batch",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Customer",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Amount",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Status",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        "Action",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(
                height: 5,
                child: Divider(color: Colors.grey.shade400, thickness: 1),
              ),

              // listview builder
              Expanded(
                child: Visibility(
                  visible: salesCollectionInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: _salesCollectionList.length,
                    separatorBuilder: (_, __) =>
                        Divider(color: Colors.grey.shade300, height: 8),
                    itemBuilder: (context, index) {
                      final item = _salesCollectionList[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        child: Row(
                          children: [
                            // Collection Date
                            Expanded(
                              flex: 1,
                              child: Text(
                                formatDate(item.collectionDate ?? ''),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            // Farm - Shed - Flock
                            Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  Text(
                                    item.farmerName ?? '',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    '${item.farmerCode ?? ''} - ${item.flockNo ?? ''}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 9),
                                  ),
                                ],
                              ),
                            ),

                            // Customer Name
                            Expanded(
                              flex: 2,
                              child: Text(
                                item.partyName ?? '',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 9),
                              ),
                            ),

                            // Collection Amount
                            Expanded(
                              flex: 1,
                              child: Text(
                                (item.collectionAmount! % 1 == 0
                                        ? item.collectionAmount!.toInt()
                                        : item.collectionAmount)
                                    .toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            // status
                            Expanded(
                              flex: 1,
                              child: Text(
                                item.status == 0
                                    ? "Draft"
                                    : item.status == 1
                                    ? "Send"
                                    : item.status == 2
                                    ? "Approved"
                                    : item.status == 3
                                    ? "Reject"
                                    : "None",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            // action
                            Expanded(
                              flex: 3,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Multi-select checkbox
                                  if (item.status != 1)
                                    Checkbox(
                                      value: isSelectedIds.contains(item.id),
                                      activeColor: Colors.blue,
                                      onChanged: (value) {
                                        if (item.id == null) return;

                                        setState(() {
                                          if (value == true) {
                                            if (!isSelectedIds.contains(
                                              item.id,
                                            )) {
                                              isSelectedIds.add(item.id!);
                                            }
                                          } else {
                                            isSelectedIds.remove(item.id);
                                          }
                                        });
                                      },
                                    ),

                                  // View
                                  if (item.status != 0)
                                    InkWell(
                                      onTap: () {
                                        Get.to(
                                          () => SalesCollectionSingleViewScreen(
                                            flockId: item.id,
                                          ),
                                        );
                                      },
                                      child: const Icon(
                                        Icons.visibility,
                                        color: Colors.blue,
                                        size: 20,
                                      ),
                                    ),

                                  // Edit
                                  if (item.status != 1)
                                    InkWell(
                                      onTap: () async {
                                        final res = await Get.to(
                                          () => SalesCollectionUpdateScreen(
                                            id: item.id,
                                          ),
                                        );

                                        if (res == true) {
                                          await _salesCollectionListApi(
                                            page: currentPage ?? 1,
                                          );
                                        }
                                      },
                                      child: const Icon(
                                        Icons.edit,
                                        color: Colors.deepPurple,
                                        size: 20,
                                      ),
                                    ),

                                  // Delete
                                  if (item.status != 1)
                                    InkWell(
                                      borderRadius: BorderRadius.circular(6),
                                      onTap: () async {
                                        await _collectionDelete(
                                          item.id.toString(),
                                        );

                                        if (mounted) {
                                          await _salesCollectionListApi(
                                            page: currentPage ?? 1,
                                          );
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          color: Colors.deepPurple.withOpacity(
                                            0.08,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              // --- Pagination UI Controls ---
              _paginationBar(),
            ],
          ),
        ),
      ),
    );
  }

  // multi select

  Future<void> _multiSelectApi() async {
    if (multiSelectInProgress) return;

    multiSelectInProgress = true;
    setState(() {});
    _salesCollectionList.clear();

    final Map<String, dynamic> requestBody = {'ids': isSelectedIds};

    ApiResponse response = await NetworkCaller.patchRequest(
      url: Urls.salesCollectionListMultiselectApiUrl,
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData["success"] == true) {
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
          duration: const Duration(seconds: 6),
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
    multiSelectInProgress = false;
    setState(() {});
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('yyyy-MM-dd').parse(date);
    return DateFormat('dd-MM-yy').format(parsedDate);
  }

  Future<void> _collectionDelete(String id) async {
    deleteMasterInProgress = true;
    setState(() {});

    ApiResponse response = await NetworkCaller.deleteRequest(
      url: Urls.salesCollectionDeleteApi(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess && response.responseData["success"] == true) {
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

    deleteMasterInProgress = false;
    setState(() {});
  }

  // pagination
  Widget _paginationBar() {
    final current = currentPage;
    final last = lastPage;

    // data na ashle ba matro 1 page thakle bar dekhabe na
    if (current == null || last == null || last <= 1) {
      return const SizedBox();
    }

    // max 5 ta page number dekhabe (current page er kache gulo)
    int start = (current - 2).clamp(1, last);
    int end = (start + 4).clamp(1, last);
    start = (end - 4).clamp(1, last);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Previous button
          TextButton(
            onPressed: current > 1 && !salesCollectionInProgress
                ? () => _salesCollectionListApi(page: current - 1)
                : null,
            child: const Text('Previous', style: TextStyle(fontSize: 11)),
          ),

          // Page numbers
          for (int p = start; p <= end; p++)
            GestureDetector(
              onTap: p == current || salesCollectionInProgress
                  ? null
                  : () => _salesCollectionListApi(page: p),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 30,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: p == current ? Colors.blue : Colors.white,
                  border: Border.all(color: Colors.blue),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$p',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: p == current ? Colors.white : Colors.blue,
                  ),
                ),
              ),
            ),

          // Next button
          TextButton(
            onPressed: current < last && !salesCollectionInProgress
                ? () => _salesCollectionListApi(page: current + 1)
                : null,
            child: const Text('Next', style: TextStyle(fontSize: 11)),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _fromDateController.dispose();
    _toDateController.dispose();
    super.dispose();
  }
}
