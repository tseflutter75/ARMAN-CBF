import 'package:armanhatcheryltd/features/BB_buy_back/presentation/screens/bug_back_screen.dart';
import 'package:armanhatcheryltd/features/DashBoard/screens/dashboard_screen.dart';
import 'package:armanhatcheryltd/features/GC/presentation/screens/gc_view_screen.dart';
import 'package:armanhatcheryltd/features/auth/presentation/AuthController.dart';
import 'package:armanhatcheryltd/features/mis%20report/presentation/screens/contract_farming_report_screen.dart';
import 'package:flutter/material.dart';
import 'package:armanhatcheryltd/features/hris/presentation/screens/home_attendance_screen.dart';
import 'package:armanhatcheryltd/features/visit/presentation/screens/visit_view_screen.dart';

class BottomNavControllerScreen extends StatefulWidget {
  final int initialIndex;

  const BottomNavControllerScreen({super.key, this.initialIndex = 0});

  @override
  State<BottomNavControllerScreen> createState() => _BottomNavControllerState();
}

class _BottomNavControllerState extends State<BottomNavControllerScreen> {
  late int selected;

  late List<Widget> _pages;
  late List<NavigationDestination> _destinations;

  @override
  void initState() {
    super.initState();

    print("USER MODEL: ${AuthController.userModel}");
    print("AGREEMENT TYPE: ${AuthController.userModel?.agreementType}");

    String agreementType =
        AuthController.userModel?.agreementType?.toUpperCase() ?? "";

    // Dynamic pages
    _pages = [const DealerWiseStatus()];

    _destinations = [
      NavigationDestination(
        icon: Image.asset("assets/images/dashboard.png", height: 30, width: 30),
        label: "Dashboard",
      ),
    ];

    // BB অথবা BOTH
    if (agreementType == "BB" || agreementType == "BOTH") {
      _pages.add(const BBViewScreen());

      _destinations.add(
        NavigationDestination(
          icon: Image.asset("assets/images/cbf.png", height: 30, width: 30),
          label: "BB",
        ),
      );
    }

    // GC অথবা BOTH
    if (agreementType == "GC" || agreementType == "BOTH") {
      _pages.add(const GCViewScreen());

      _destinations.add(
        NavigationDestination(
          icon: Image.asset("assets/images/cbf.png", height: 30, width: 30),
          label: "GC",
        ),
      );
    }

    // Common pages
    _pages.addAll([const VisitScreen(), HomeScreen()]);

    _destinations.addAll([
      NavigationDestination(
        icon: Image.asset("assets/images/farmvisit.png", height: 30, width: 30),
        label: "Farm Visit",
      ),
      NavigationDestination(
        icon: Image.asset("assets/images/hris.png", height: 30, width: 30),
        label: "HRIS",
      ),
    ]);

    selected = widget.initialIndex.clamp(0, _pages.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 0.1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        child: KeyedSubtree(key: ValueKey(selected), child: _pages[selected]),
      ),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey.shade200, width: 1),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: Colors.white,

            indicatorColor: Colors.blue.withOpacity(0.2),
            labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
              states,
            ) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w600,
                );
              }

              return const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w400,
              );
            }),
          ),
          child: NavigationBar(
            selectedIndex: selected,
            elevation: 10,
            onDestinationSelected: (value) {
              setState(() {
                selected = value;
              });
            },
            destinations: _destinations,
          ),
        ),
      ),
    );
  }
}

// class BottomNavControllerScreen extends StatefulWidget {
//   final int initialIndex;

//   const BottomNavControllerScreen({super.key, this.initialIndex = 0});

//   @override
//   State<BottomNavControllerScreen> createState() => _BottomNavControllerState();
// }

// class _BottomNavControllerState extends State<BottomNavControllerScreen> {
//   late int selected;

//   final List<Widget> _pages = [
//     const DealerWiseStatus(),
//     const BBViewScreen(),
//     const GCViewScreen(),
//     const VisitScreen(),
//     HomeScreen(),
//   ];

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     selected = widget.initialIndex;
//   }

//   @override
//   Widget build(BuildContext context) {
//     AuthController.userModel!.agreementType == "GC";
//     return Scaffold(
//       // AnimatedSwitcher for smooth transitions
//       body: AnimatedSwitcher(
//         duration: const Duration(milliseconds: 300),
//         transitionBuilder: (child, animation) {
//           return FadeTransition(
//             opacity: animation,
//             child: SlideTransition(
//               position: Tween<Offset>(
//                 begin: const Offset(0.0, 0.1),
//                 end: Offset.zero,
//               ).animate(animation),
//               child: child,
//             ),
//           );
//         },
//         child: _pages[selected],
//       ),
//       bottomNavigationBar: Container(
//         decoration: BoxDecoration(
//           border: Border(
//             top: BorderSide(
//               color: Colors.grey.shade200, // Border color
//               width: 1, // Border thickness
//             ),
//           ),
//         ),
//         child: NavigationBarTheme(
//           data: NavigationBarThemeData(
//             backgroundColor: Colors.white,
//             indicatorColor: Colors.white.withOpacity(0.2),

//             // 🔸 Label text color customization
//             labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
//               Set<WidgetState> states,
//             ) {
//               if (states.contains(WidgetState.selected)) {
//                 return const TextStyle(
//                   color: Colors.blue,
//                   fontWeight: FontWeight.w600,
//                 );
//               }
//               return const TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.w400,
//               );
//             }),
//           ),
//           child: NavigationBar(
//             selectedIndex: selected,
//             elevation: 10,
//             onDestinationSelected: (value) {
//               setState(() => selected = value);
//             },
//             destinations: [
//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/dashboard.png",
//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Dashboard",
//               ),

//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/cbf.png",
//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "BB",
//               ),

//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/cbf.png",
//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "GC",
//               ),

//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/farmvisit.png",
//                   height: 30,
//                   width: 30,
//                 ),
//                 label: "Farm Visit",
//               ),

//               NavigationDestination(
//                 icon: Image.asset(
//                   "assets/images/hris.png",

//                   height: 30,
//                   width: 30,
//                 ),

//                 label: "HRIS",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
