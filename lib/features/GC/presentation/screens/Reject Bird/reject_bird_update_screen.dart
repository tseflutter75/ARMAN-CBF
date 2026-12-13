import 'package:armanhatcheryltd/app/urls.dart';
import 'package:armanhatcheryltd/core/services/network_caller.dart';
import 'package:armanhatcheryltd/features/GC/data/models/reject%20bird/reject_bird_editable_model.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/circular_progress_indicator.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/custom_textfeild.dart';
import 'package:armanhatcheryltd/features/common/presentation/widgets/screen_background.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RejectBirdUpdateScreen extends StatefulWidget {
  final int? rejectId;
  const RejectBirdUpdateScreen({super.key, this.rejectId});
  @override
  State<RejectBirdUpdateScreen> createState() => _RejectBirdUpdateScreenState();
}

class _RejectBirdUpdateScreenState extends State<RejectBirdUpdateScreen> {
  final qtyController = TextEditingController();
  final reasonController = TextEditingController();

  final GlobalKey<FormState> _fromKey = GlobalKey<FormState>();

  bool rejectInProgress = false;

  bool flockInProgress = false;

  // flock sales create
  final List<RejectBirdEditableModel> _flockList = [];
  RejectBirdEditableModel? selectedFlock;

  RejectBirdEditableModel? items;

  Future<void> rejectBirdEditableApi(String id) async {
    _flockList.clear();
    ApiResponse response = await NetworkCaller.getRequest(
      url: Urls.rejectBirdEditableData(id),
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
      final data = response.responseData;

      items = RejectBirdEditableModel.fromJson(
        Map<String, dynamic>.from(data['editable_data']),
      );

      qtyController.text = items?.qty?.toString() ?? "0";
      reasonController.text = items?.reason?.toString() ?? "";

      for (Map<String, dynamic> flockJson in data['flocks']) {
        for (Map<String, dynamic> flockJson in data['flocks']) {
          final flockModelall = RejectBirdEditableModel.fromFlockJson(
            flockJson,
          );

          _flockList.add(flockModelall);
        }
      }

      selectedFlock = _flockList.firstWhere(
        (farm) => farm.flocksID == items!.flockId,
      );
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    rejectBirdEditableApi(widget.rejectId.toString());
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
              "Bird Reject Edit",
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
                const SizedBox(height: 10),

                // farm shed flock
                DropdownSearch<RejectBirdEditableModel>(
                  items: _flockList,
                  itemAsString: (RejectBirdEditableModel p) =>
                      '${p.farmerName ?? ''} - ${p.farmerCode ?? ''} - ${p.flockNo ?? ''}',
                  selectedItem: selectedFlock,
                  onChanged: (RejectBirdEditableModel? pur) async {
                    setState(() {
                      selectedFlock = pur;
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
                  validator: (RejectBirdEditableModel? pur) =>
                      pur == null ? "Please select a dealer shed batch" : null,
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: qtyController,
                  labelText: "Qty",
                  keyboardType: TextInputType.number,
                  filled: true,
                  fillColor: Colors.white,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter qty ";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                CustomTextField(
                  controller: reasonController,
                  labelText: "Reason",
                  filled: true,
                  fillColor: Colors.white,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter reason";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 10),

                Visibility(
                  visible: rejectInProgress == false,
                  replacement: Center(child: CustomCircularProgressIndicator()),

                  child: FilledButton(
                    onPressed: () async {
                      rejectBirdUpdateApi(widget.rejectId.toString());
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
    );
  }

  Future<void> rejectBirdUpdateApi(String id) async {
    if (rejectInProgress) return;

    rejectInProgress = true;
    setState(() {});

    final Map<String, dynamic> requestBody = {
      "flock_id": selectedFlock?.flocksID.toString(),
      "shed_id": selectedFlock?.farmerId.toString(),
      "farm_id": selectedFlock?.farmId.toString(),
      "qty": qtyController.text.trim(),
      "reason": reasonController.text.trim(),
    };

    ApiResponse response = await NetworkCaller.putRequest(
      url: Urls.rejectBirdUpdateApi(id),
      body: requestBody,
      token: AuthController.accessToken,
    );

    if (response.isSuccess) {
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
    rejectInProgress = false;
    setState(() {});
  }

  void _clearAllControllers() {
    reasonController.clear();
    qtyController.clear();
    setState(() {
      selectedFlock = null;
    });
  }

  @override
  void dispose() {
    reasonController.dispose();
    qtyController.dispose();
    super.dispose();
  }
}
