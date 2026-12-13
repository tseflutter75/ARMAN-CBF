import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/data/daily_sales_flock_list_model.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/presentation/screens/Daily%20Flock%20Sales/flock_sales_entry_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/presentation/screens/Daily%20Flock%20Sales/flock_sales_singleview_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/sales/presentation/screens/Daily%20Flock%20Sales/flock_sales_update_screen.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:intl/intl.dart';

class FlockSalesViewScreen extends StatefulWidget {
  const FlockSalesViewScreen({super.key});

  @override
  State<FlockSalesViewScreen> createState() => _FlockSalesViewScreenState();
}

class _FlockSalesViewScreenState extends State<FlockSalesViewScreen> {
  bool saleFlockListInProgress = false;

  final List<DailySalesFlockListModel> _flockSalesList = [];
  final List<DailySalesFlockListModel> dropdownFlockSalesList = [];
  DailySalesFlockListModel? selectedSalesFlock;

  Future<void> _getflockSalesApi({int page = 1, String? name}) async {
    saleFlockListInProgress = true;
    setState(() {});

    _flockSalesList.clear();

    String url = '${Urls.dailySalesFlockListUrl}?page=$page';

    if (name != null) {
      url += '&search=$name';
    }

    ApiResponse response = await NetworkCaller.getRequest(
      url: url,
      token: AuthController.accessToken,
    );

    if (!mounted) return;

    if (response.isSuccess && response.responseData['success'] == true) {
      final data = response.responseData;

      for (Map<String, dynamic> shedJson in data['data']['data']) {
        final shedModel = DailySalesFlockListModel.fromJson(shedJson);
        _flockSalesList.add(shedModel);
      }
      if (name == null && dropdownFlockSalesList.isEmpty) {
        dropdownFlockSalesList.addAll(_flockSalesList);
      }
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
    if (mounted) {
      saleFlockListInProgress = false;
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    // _getflockSalesApi(page: _currentPage);
    _getflockSalesApi();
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
              "Batch Sales List",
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
            _flockSalesList.clear();
            dropdownFlockSalesList.clear();
            selectedSalesFlock = null;
            await _getflockSalesApi();
          },
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  var res = await Get.to(() => FlockSalesEntryScreen());
                  if (res == true) {
                    await _getflockSalesApi();
                  }
                  setState(() {});
                },

                child: Padding(
                  padding: EdgeInsets.only(
                    left:
                        MediaQuery.of(context).size.width *
                        0.6, // screen-er 50%
                  ),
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
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: DropdownSearch<DailySalesFlockListModel>(
                  items: dropdownFlockSalesList,
                  itemAsString: (DailySalesFlockListModel p) =>
                      p.farmerName.toString(),
                  selectedItem: selectedSalesFlock,
                  onChanged: (DailySalesFlockListModel? pur) async {
                    setState(() {
                      selectedSalesFlock = pur;
                    });

                    await _getflockSalesApi(name: pur!.farmerName.toString());
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        hintText: "Search Dealer...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      hintText: "Search Dealer...",
                      hintStyle: TextStyle(color: Colors.grey),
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
                  validator: (DailySalesFlockListModel? pur) =>
                      pur == null ? "Please select a dealer" : null,
                ),
              ),

              ///////////////////////////////////////////////////////////////////////////////////
              const SizedBox(height: 16),
              // Table Headers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: const [
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Sales Date",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        "Qty",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Weight",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Rate",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Total",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        "Action",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 10,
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

              // Attendance List leave history
              Expanded(
                child: Visibility(
                  visible: saleFlockListInProgress == false,
                  replacement: CustomCircularProgressIndicator(),
                  child: ListView.separated(
                    itemCount: _flockSalesList.length,
                    separatorBuilder: (_, __) => SizedBox(
                      height: 5,
                      child: Divider(color: Colors.grey.shade400, thickness: 1),
                    ),
                    itemBuilder: (context, index) {
                      final item = _flockSalesList[index];

                      print(item.totalWeight);
                      print(item.rate);
                      print(item.totalRate);

                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                formatDate(item.salesDate.toString()),
                                maxLines: 2,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 1,
                              child: Text(
                                item.quantity?.toString() ?? '0',
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                (item.totalWeight ?? 0.0)
                                    .toDouble()
                                    .toStringAsFixed(2),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                (item.rate ?? 0.0).toDouble().toStringAsFixed(
                                  2,
                                ),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Text(
                                item.totalRate.toString(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ),

                            Expanded(
                              flex: 2,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Get.to(
                                        () => SalesFlockSingleView(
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
                                  const SizedBox(width: 2),

                                  InkWell(
                                    onTap: () async {
                                      var res = await Get.to(
                                        () =>
                                            FlockSalesUpdateScreen(iD: item.id),
                                      );
                                      if (res == true) {
                                        await _getflockSalesApi();
                                      }
                                      setState(() {});
                                    },
                                    child: const Icon(
                                      Icons.edit,
                                      color: Colors.deepPurple,
                                      size: 20,
                                    ),
                                  ),

                                  const SizedBox(width: 2),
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
            ],
          ),
        ),
      ),
    );
  }

  String formatDate(String? date) {
    if (date == null || date.isEmpty) return '';

    final parsedDate = DateFormat('dd-MM-yyyy').parse(date);
    return DateFormat('dd-MM-yy').format(parsedDate);
  }
}
