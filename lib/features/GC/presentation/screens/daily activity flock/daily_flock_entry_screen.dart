import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/cause_of_dead_list_model.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/farm_flock_shed_deatisl.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/farm_flock_shed_list.dart';
import 'package:armanhatcheryltd/features/GC/data/models/daily%20activity%20flock/issu_item_model.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DailyActivityEntryScreen extends StatefulWidget {
  const DailyActivityEntryScreen({super.key});

  @override
  State<DailyActivityEntryScreen> createState() =>
      _DailyActivityEntryScreenState();
}

class _DailyActivityEntryScreenState extends State<DailyActivityEntryScreen> {
  // flock
  final shedFlockController = TextEditingController();
  final ageDayController = TextEditingController();
  final activityDateController = TextEditingController();
  final birdTypeController = TextEditingController();
  final businessUnitController = TextEditingController();

  // mortality
  final todayDeadController = TextEditingController();
  final birdQtyController = TextEditingController();
  final totalDeadController = TextEditingController();
  final deadPercentageController = TextEditingController();
  final birdStockController = TextEditingController();
  final naturalDeadController = TextEditingController();
  final culledDeadController = TextEditingController();
  final temperatureController = TextEditingController();
  final humidityController = TextEditingController();
  final veterinaryMedicineController = TextEditingController();

  // feed
  final feedUsedKgController = TextEditingController();
  final feedUsedGmController = TextEditingController();
  final feedStockOpeningController = TextEditingController();
  final todaysFeedController = TextEditingController();
  final cumStandardController = TextEditingController();
  final cumActualController = TextEditingController();
  final feedStockController = TextEditingController();

  // weight
  final bodyWeightController = TextEditingController();
  final bodyWeightStandardController = TextEditingController();
  final fcrStdController = TextEditingController();
  final fcrActualController = TextEditingController();

  // final FocusNode todayDeadFocusNode = FocusNode();
  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  bool flockInProgress = false;
  bool flockEntryInProgress = false;

  String? selectedYesNo;
  final List<String> yesNoList = ["Yes", "No"];

  int baseDead = 0;
  double? stockdata;

  DateTime? selectedFlockDate;
  DateTime? selectedActivityDate;

  // farm shed flock list api...
  final List<FarmFlockShedListModel> _flockList = [];
  FarmFlockShedListModel? selectedFlock;
  Future<void> _flockListApi() async {
    _flockList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.farmShedFlockListUrl,
      token: AuthController.accessToken,
    );
    if (!mounted) return;
    if (response.isSuccess) {
      final flockData = response.responseData;
      for (Map<String, dynamic> flockJson in flockData['data']) {
        final flockModelall = FarmFlockShedListModel.fromJson(flockJson);
        _flockList.add(flockModelall);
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
  }

  // farm shed flock details api...
  List<FeedItemModel> _feeditemList = [];
  FeedItemModel? SelectedFeedItem;

  Future<void> _flockDeatilsApi({String? id, String? activityDate}) async {
    ApiResponse response = await NetworkCaller.getRequest(
      url:
          '${Urls.farmShedDetailsUrl(id.toString())}?activity_date=$activityDate',
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final flockdetailsData = response.responseData;

      final Map<String, dynamic> flockdetailsJson = response.responseData;
      final flockModelall = FarmFlockShedDetailsModel.fromJson(
        flockdetailsJson,
      );

      if (flockdetailsJson["items"] != null) {
        for (Map<String, dynamic> json in flockdetailsData['items']) {
          final model = FeedItemModel.fromJson(json);
          _feeditemList.add(model);
        }
      }

      // flock ............................................................................
      ageDayController.text = flockModelall.ageDay?.toString() ?? "";
      activityDateController.text = flockModelall.activityDate ?? "";
      birdTypeController.text = flockModelall.birdType ?? "";
      // businessUnitController.text = flockModelall.businessUnit ?? "";
      birdQtyController.text = flockModelall.totalBird.toString();
      totalDeadController.text = flockModelall.totalDead ?? "";

      // mortality................................................................................
      // for dead %
      double totalBird = double.tryParse(birdQtyController.text) ?? 0.0;
      double totalDead = double.tryParse(totalDeadController.text) ?? 0.0;
      if (totalBird > 0) {
        double percentage = (totalDead / totalBird) * 100;

        deadPercentageController.text = percentage.toStringAsFixed(2);
      } else {
        deadPercentageController.text = "0.00";
      }

      // for bird stock
      int totalBirdQty = int.tryParse(birdQtyController.text) ?? 0;
      int totalDeadQty = int.tryParse(totalDeadController.text) ?? 0;
      int birdStock = totalBirdQty - totalDeadQty;
      birdStockController.text = birdStock.toString();

      // bird + -
      baseDead = int.tryParse(flockModelall.totalDead?.toString() ?? "0") ?? 0;
      totalDeadController.text = baseDead.toString();
      // The calculation is being called for the first time after the API loads.
      updateDeadAndStock(todayDeadController.text);

      // feed .....................................................................................

      cumStandardController.text = flockModelall.totalFeedWeightUsed.toString();
      todaysFeedController.text = flockModelall.totalFeedWeightIssued
          .toString();

      cumActualController.text = flockModelall.averageBodyWeight.toString();
      feedStockController.text = flockModelall.feedStock.toString();
      bodyWeightStandardController.text = flockModelall.weightStd.toString();
      fcrStdController.text =
          flockModelall.fcrStd?.toStringAsFixed(3) ?? "0.000";

      // + -

      baseFeedStock = double.tryParse(stockdata.toString()) ?? 0.0;
      feedStockController.text = baseFeedStock.toString();

      baseCumActual =
          double.tryParse(flockModelall.averageBodyWeight.toString()) ?? 0.0;
      cumActualController.text = baseCumActual.toString();

      // body weight
      calculateFCR();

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

  void calculateFCR() {
    double bodyWeight = double.tryParse(bodyWeightController.text) ?? 0.0;
    double cumActual =
        double.tryParse(cumActualController.text) ?? 0.0; // Cum. (Actual)
    double birdStock =
        double.tryParse(birdStockController.text) ?? 0.0; // Bird Stock

    if (bodyWeight > 0 && cumActual > 0 && birdStock > 0) {
      double fcr = cumActual / (birdStock * (bodyWeight / 1000));

      fcrActualController.text = fcr.toStringAsFixed(3);
    } else {
      fcrActualController.text = "0.000";
    }
  }

  // cause of dead
  final List<CauseOfDeadListModel> _causedeadList = [];
  CauseOfDeadListModel? selectedCauseDead;
  Future<void> _causeDeadListApi() async {
    _causedeadList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.causeOfDeadUrl,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final Data = response.responseData;
      for (Map<String, dynamic> Json in Data['data']) {
        final modelall = CauseOfDeadListModel.fromJson(Json);
        _causedeadList.add(modelall);
      }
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

  // issse item pai
  Future<void> _issueItemApi(String fid, String iID) async {
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.issueItemURL(fid, iID),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final Data = response.responseData;

      setState(() {
        stockdata = (Data['currentStock'] as num?)?.toDouble();
      });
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

  // To preserve the actual total received from the API
  void updateDeadAndStock(String value) {
    int todayDead = int.tryParse(value) ?? 0;
    int openingBird = int.tryParse(birdQtyController.text) ?? 0;

    // 1. Total Dead = Base Dead from API + Today's Dead
    int newTotalDead = baseDead + todayDead;
    totalDeadController.text = newTotalDead.toString();

    // 2. Bird Stock = Total Birds - New Total Dead
    int newBirdStock = openingBird - newTotalDead;

    if (newBirdStock < 0) {
      newBirdStock = 0;
    }

    birdStockController.text = newBirdStock.toString();

    // 3. New Dead Percentage (%) Calculation
    if (openingBird > 0) {
      double percentage = (newTotalDead / openingBird) * 100;
      deadPercentageController.text = percentage.toStringAsFixed(2);
    } else {
      deadPercentageController.text = "0.00";
    }
  }

  // feed
  double baseCumActual = 0.0; // এপিআই থেকে আসা আসল Cum. (Actual)
  double baseFeedStock = 0.0; // এপিআই থেকে আসা আসল Feed Stock (Opening

  // void updateFeed(String value) {
  //   double todayFeedUsed =
  //       double.tryParse(value) ?? 0.0; // daily feed intake gm;

  //   double birdStock = double.tryParse(birdStockController.text) ?? 0.0;

  //   double newFeedStock = baseFeedStock - todayFeedUsed;
  //   feedStockController.text = newFeedStock.toStringAsFixed(2);

  //   //  feed usef (kg);
  //   if (birdStock > 0) {
  //     double feedUsedGm = (todayFeedUsed * birdStock) / 1000; // test
  //     feedUsedGmController.text = feedUsedGm.toStringAsFixed(2);
  //   } else {
  //     feedUsedGmController.text = "0.00";
  //   }

  //   // feed stock cal
  //   // feedStockController.text = feedstock(
  //   //   int.tryParse(feedStockOpeningController.text) ?? 0,
  //   //   50,
  //   // ).toString();

  //   double newCumActual = baseCumActual + todayFeedUsed;
  //   cumActualController.text = newCumActual.toStringAsFixed(2);
  // }

  void updateFeed(String value) {
    // Daily Feed Intake (gm)
    double todayFeedUsed = double.tryParse(value) ?? 0.0;

    // Bird Stock
    double birdStock = double.tryParse(birdStockController.text) ?? 0.0;

    // Feed Stock Opening (kg)
    double feedStockOpening =
        double.tryParse(feedStockOpeningController.text) ?? 0.0;

    // Feed Used (kg)
    double feedUsedKg = (todayFeedUsed * birdStock) / 1000;

    feedUsedGmController.text = feedUsedKg.toStringAsFixed(2);

    // Remaining Feed Stock (kg)
    double remainingFeedStock = feedStockOpening - feedUsedKg;

    feedStockController.text = remainingFeedStock.toStringAsFixed(2);

    // Cumulative Actual
    double newCumActual = baseCumActual + todayFeedUsed;

    cumActualController.text = newCumActual.toStringAsFixed(2);
  }

  // date condition
  DateTime? get minActivityDate {
    if (selectedFlockDate == null) return null;

    return DateTime(
      selectedFlockDate!.year,
      selectedFlockDate!.month,
      selectedFlockDate!.day,
    );
  }

  DateTime? get maxActivityDate {
    if (selectedFlockDate == null) return null;

    return minActivityDate!.add(const Duration(days: 50));
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    todayDeadController.text = '0';

    _causeDeadListApi();
    _flockListApi();
    selectedYesNo = "No";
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
          icon: Icon(Icons.arrow_back),
        ),
        centerTitle: true,
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Daily Flock Activity",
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
                // flock information
                Container(
                  height: 30,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFF104B95), // Darker Blue
                        Color(0xFF1560B7), // Lighter Blue
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Flock Information",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // farm shed flock
                DropdownSearch<FarmFlockShedListModel>(
                  items: _flockList,
                  itemAsString: (FarmFlockShedListModel p) =>
                      '${p.farmName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (FarmFlockShedListModel? pur) async {
                    setState(() {
                      selectedFlock = pur;

                      if (pur != null) {
                        selectedFlockDate = pur.flockOpenDate == null
                            ? null
                            : DateTime.tryParse(pur.flockOpenDate!);
                      } else {
                        selectedFlockDate = null;
                      }

                      selectedActivityDate = null;
                      activityDateController.clear();

                      _clearforFramshedfeild();
                    });

                    // FocusScope.of(context).requestFocus(todayDeadFocusNode);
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
                  validator: (FarmFlockShedListModel? pur) =>
                      pur == null ? "Please select a dealer farm batch" : null,
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: ageDayController,
                        labelText: "Age Day",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: TextFormField(
                        controller: activityDateController,
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: "Activity Date",
                          suffixIcon: const Icon(Icons.calendar_today_outlined),
                          labelText: "Activity Date",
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
                          if (selectedFlock == null ||
                              selectedFlockDate == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Please Select a Batch"),
                              ),
                            );
                            return;
                          }

                          final DateTime firstDate = minActivityDate!;
                          final DateTime lastDate = maxActivityDate!;

                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: selectedActivityDate ?? firstDate,
                            firstDate: firstDate,
                            lastDate: lastDate,
                          );

                          if (pickedDate == null) return;

                          setState(() {
                            selectedActivityDate = pickedDate;

                            activityDateController.text = DateFormat(
                              'dd-MM-yyyy',
                            ).format(pickedDate);
                          });

                          await _flockDeatilsApi(
                            id: selectedFlock!.id.toString(),
                            activityDate: DateFormat(
                              'yyyy-MM-dd',
                            ).format(pickedDate),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // CustomTextField(
                //   controller: birdTypeController,
                //   labelText: "Bird Type",
                //   readOnly: true,
                //   filled: true,
                //   fillColor: Color(0xFFEEF3F6),
                // ),
                // const SizedBox(height: 10),

                // Mortality information................................
                Container(
                  height: 30,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFF104B95), // Darker Blue
                        Color(0xFF1560B7), // Lighter Blue
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Mortality Information",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: todayDeadController,
                  // focusNode: todayDeadFocusNode,
                  labelText: "Today's Dead",
                  filled: true,
                  fillColor: Colors.white,
                  keyboardType: TextInputType.number,

                  onChanged: (value) {
                    setState(() {
                      updateDeadAndStock(value);
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please select today's dead";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: birdQtyController,
                        labelText: "Bird Qty (Opening)",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: CustomTextField(
                        controller: totalDeadController,
                        labelText: "Total Dead",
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
                        controller: deadPercentageController,
                        labelText: "Dead (%)",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: birdStockController,
                        labelText: "Bird Stock",
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                        readOnly: true,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                DropdownSearch<CauseOfDeadListModel>(
                  items: _causedeadList,
                  itemAsString: (CauseOfDeadListModel p) =>
                      p.lookupValue.toString(),
                  selectedItem: selectedCauseDead,
                  onChanged: (CauseOfDeadListModel? pur) {
                    setState(() {
                      selectedCauseDead = pur;
                    });
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Cause of Dead",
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
                      labelText: "Cause of Dead",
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
                  // validator: (CauseOfDeadListModel? pur) =>
                  //     pur == null ? "Please select a cause fo dead" : null,
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: naturalDeadController,
                        labelText: "Natural Dead",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: culledDeadController,
                        labelText: "Culled Dead",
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
                        controller: temperatureController,
                        labelText: "Temperature",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),

                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: humidityController,
                        labelText: "Humidity",
                        keyboardType: TextInputType.number,
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                CustomTextField(
                  controller: veterinaryMedicineController,
                  labelText: "Veterinary Medicine",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                ),
                const SizedBox(height: 10),

                // Feed information................................
                Container(
                  height: 30,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFF104B95), // Darker Blue
                        Color(0xFF1560B7), // Lighter Blue
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Feed Information",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                DropdownSearch<FeedItemModel>(
                  items: _feeditemList,
                  itemAsString: (FeedItemModel p) => p.itemName.toString(),
                  selectedItem: SelectedFeedItem,
                  onChanged: (FeedItemModel? pur) async {
                    setState(() {
                      SelectedFeedItem = pur;
                    });

                    if (pur != null &&
                        pur.itemId != null &&
                        selectedFlock != null &&
                        selectedFlock!.id != null) {
                      await _issueItemApi(
                        selectedFlock!.id.toString(),
                        pur.itemId.toString(),
                      );

                      baseFeedStock =
                          double.tryParse(stockdata.toString()) ?? 0.0;

                      feedStockController.text =
                          stockdata?.toStringAsFixed(2) ?? "0.0";
                      feedStockOpeningController.text =
                          stockdata?.toStringAsFixed(2) ?? "0.0";

                      // feedStockController.text = feedstockOpening(
                      //   stockdata,
                      // ).toString();
                    } else {
                      feedStockController.clear();
                      feedStockOpeningController.clear();
                    }

                    // baseFeedStock =
                    //     double.tryParse(stockdata.toString()) ?? 0.0;

                    // Feed Stock Opening (kg)
                    // feedStockOpeningController.text = (baseFeedStock * 50)
                    //     .toStringAsFixed(2);

                    // Initial Feed Stock
                    // feedStockController.text = baseFeedStock.toStringAsFixed(
                    //   2,
                    // );

                    // Reset calculation
                    // feedUsedGmController.text = "0.00";
                  },
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search),
                        labelText: "Issue Item",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    showSelectedItems: false,
                  ),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Issue Item",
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

                CustomTextField(
                  controller: feedUsedKgController,
                  labelText: "Daily Feed Intake(gm)",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                  onChanged: (value) {
                    updateFeed(value);
                  },
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: feedUsedGmController,
                        labelText: "Feed Used (kg)",
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                    const SizedBox(width: 10),

                    Expanded(
                      child: CustomTextField(
                        controller: feedStockOpeningController,
                        labelText: "Feed Stock (kg)",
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
                        controller: todaysFeedController,
                        labelText: "Today's Feed (Standard)",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: CustomTextField(
                        controller: cumStandardController,
                        labelText: "Cum. (Standard)",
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
                        controller: cumActualController,
                        labelText: "Cum. (Actual)",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: CustomTextField(
                        controller: feedStockController,
                        labelText: "Feed Stock",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                /// weight information..................................................
                Container(
                  height: 30,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFF104B95), // Darker Blue
                        Color(0xFF1560B7), // Lighter Blue
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "Weight Information",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                CustomTextField(
                  controller: bodyWeightController,
                  labelText: "Body Weight *",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,
                  onChanged: (value) {
                    calculateFCR();
                  },
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: bodyWeightStandardController,
                        labelText: "Body Weight (Standard)",
                        readOnly: true,
                        filled: true,
                        fillColor: Color(0xFFEEF3F6),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: DropdownSearch<String>(
                        items: yesNoList,
                        selectedItem: selectedYesNo,
                        onChanged: (String? value) {
                          setState(() {
                            selectedYesNo = value;
                          });
                        },
                        popupProps: const PopupProps.menu(
                          showSearchBox:
                              false, // মাত্র ২টা অপশন তাই সার্চ বক্সের প্রয়োজন নেই
                          showSelectedItems: false,
                        ),
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Water Sanitized 3 PPM", //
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
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: fcrStdController,
                  labelText: "FCR (STD)",
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  controller: fcrActualController,
                  labelText: "FCR (Actual)",
                  readOnly: true,
                  filled: true,
                  fillColor: Color(0xFFEEF3F6),
                ),

                const SizedBox(height: 16),

                Visibility(
                  visible: flockEntryInProgress == false,
                  replacement: Center(child: CircularProgressIndicator()),

                  child: FilledButton(
                    onPressed: () async {
                      if (_fromKey.currentState!.validate()) {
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

                        _flockEntry();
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
                      "Submit",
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

  Future<void> _flockEntry() async {
    if (flockEntryInProgress) return;

    flockEntryInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "flock_id": selectedFlock?.id,
      "age_day": ageDayController.text.trim(),
      "activity_date": activityDateController.text.trim(),
      "bird_type": birdTypeController.text.trim(),
      "total_dead_today": int.tryParse(todayDeadController.text.trim()),
      "total_bird": birdQtyController.text.trim(),
      "total_dead": totalDeadController.text.trim(),
      "dead_percentage": deadPercentageController.text.trim(),
      "total_firm_bird": birdStockController.text.trim(),
      "cause_of_dead_id": selectedCauseDead?.id ?? "",
      "natural_dead": naturalDeadController.text.trim(),
      "culled_dead": culledDeadController.text.trim(),
      "temperature": temperatureController.text.trim(),
      "humidity": humidityController.text.trim(),
      "veterinary_medicine": veterinaryMedicineController.text.trim(),
      "item_id": SelectedFeedItem?.itemId,
      "total_feed_weight_used_today": feedUsedKgController.text.trim(),
      // "total_feed_weight_used_today_gm": feedUsedGmController.text.trim(),
      "feed_used_kg": feedUsedGmController.text.trim(),
      "feed_stock_opening": feedStockOpeningController.text.trim(),
      "total_feed_weight_issued": todaysFeedController.text.trim(),
      "total_feed_weight_used": cumStandardController.text.trim(),
      "average_body_weight": cumActualController.text.trim(),
      "feed_stock": feedStockController.text.trim(),

      "total_gained_weight_today": bodyWeightController.text.trim(),
      "weight_std": bodyWeightStandardController.text.trim(),
      "is_sanitized": selectedYesNo == "Yes" ? 1 : 0,
      "fcr_std": fcrStdController.text.trim(),
      "fcr": fcrActualController.text.trim(),
      "status": "1",
    };

    ApiResponse response = await NetworkCaller.postRequest(
      url: Urls.flockEntryUrl,
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      _clearAllControllers();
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
    flockEntryInProgress = false;
    setState(() {});
  }

  void _clearforFramshedfeild() {
    ageDayController.clear();
    activityDateController.clear();
    birdTypeController.clear();
    birdQtyController.clear();
    totalDeadController.clear();
    deadPercentageController.clear();
    birdStockController.clear();
    // todayDeadController.clear();
    cumStandardController.clear();
    todaysFeedController.clear();
    cumActualController.clear();
    feedStockController.clear();
    bodyWeightController.clear();
    bodyWeightStandardController.clear();
    fcrStdController.clear();
    fcrActualController.clear();
    selectedYesNo = "No";
  }

  void _clearAllControllers() {
    ageDayController.clear();
    activityDateController.clear();
    birdTypeController.clear();
    birdQtyController.clear();
    // totalDeadController.clear();
    deadPercentageController.clear();
    birdStockController.clear();
    todayDeadController.clear();
    cumStandardController.clear();
    todaysFeedController.clear();
    cumActualController.clear();
    feedStockController.clear();
    bodyWeightController.clear();
    bodyWeightStandardController.clear();
    fcrStdController.clear();
    fcrActualController.clear();
    naturalDeadController.clear();
    culledDeadController.clear();
    temperatureController.clear();
    humidityController.clear();
    veterinaryMedicineController.clear();
    feedUsedKgController.clear();
    feedUsedGmController.clear();
    feedStockOpeningController.clear();

    setState(() {
      selectedFlock = null;
      selectedCauseDead = null;
      SelectedFeedItem = null;

      _feeditemList.clear(); // 🔥 only once here
    });

    _causeDeadListApi();
  }

  @override
  void dispose() {
    ageDayController.dispose();
    activityDateController.dispose();
    birdTypeController.dispose();
    birdQtyController.dispose();
    totalDeadController.dispose();
    deadPercentageController.dispose();
    birdStockController.dispose();
    todayDeadController.dispose();
    cumStandardController.dispose();
    todaysFeedController.dispose();
    cumActualController.dispose();
    feedStockController.dispose();
    bodyWeightController.dispose();
    bodyWeightStandardController.dispose();
    fcrStdController.dispose();
    fcrActualController.dispose();

    naturalDeadController.dispose();
    culledDeadController.dispose();
    temperatureController.dispose();
    humidityController.dispose();
    veterinaryMedicineController.dispose();
    feedUsedKgController.dispose();
    feedUsedGmController.dispose();
    feedStockOpeningController.dispose();
    // todayDeadFocusNode.dispose();

    super.dispose();
  }
}
