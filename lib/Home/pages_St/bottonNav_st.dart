// Single clean implementation of BottomNavSt (no duplicates)
import 'package:eduction/Home/pages_St/Home_st.dart';
import 'package:eduction/Home/pages_St/Rells.dart';
import 'package:eduction/Home/pages_St/carts.dart';
import 'package:eduction/Home/pages_St/coures.dart';
import 'package:eduction/Home/pages_St/profile.dart';
import 'package:eduction/Home/pages_St/serach_st.dart';
import 'package:eduction/Home/pages_St/tools.dart';
import 'package:eduction/core/ui/config/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:animations/animations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BottomNavSt extends ConsumerStatefulWidget {
  const BottomNavSt({Key? key}) : super(key: key);

  @override
  ConsumerState<BottomNavSt> createState() => _BottomNavStState();
}

class _BottomNavStState extends ConsumerState<BottomNavSt> {
  int _selectedIndex = 0;
  int _previousIndex = 0;

  static final List<Widget> _pages = <Widget>[
    HomeSt(),
    Coures(),
    ToolsStPage(),
    ProfileStPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _previousIndex = _selectedIndex;
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: PageTransitionSwitcher(
        duration: Duration(milliseconds: 400),
        reverse: _selectedIndex < _previousIndex,
        transitionBuilder: (child, animation, secondaryAnimation) {
          return FadeThroughTransition(
            animation: animation,
            secondaryAnimation: secondaryAnimation,
            child: child,
            fillColor: cs.surface,
          );
        },
        child: _pages[_selectedIndex],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: ClipPath(
        clipper: _RhombusClipper(),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.primary, AppColor.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: FloatingActionButton(
            backgroundColor: Colors.transparent,
            elevation: 0,
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => SerachSt()));
            },
            child: Icon(Icons.search, color: cs.onPrimary),
            tooltip: 'بحث',
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: cs.surface,
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: SizedBox(
          height: 60,
          child: Row(
            children: [
              Expanded(child: _navItem(Icons.home, 'الرئيسية', 0, cs)),
              Expanded(
                child: _navItem(Icons.video_collection, 'الدورات', 1, cs),
              ),
              const SizedBox(width: 70), // Space for FAB
              Expanded(child: _navItem(Icons.build, 'أدوات', 2, cs)),
              Expanded(
                child: _navItem(Icons.person_2_outlined, 'حسابي', 3, cs),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index, ColorScheme cs) {
    final selected = _selectedIndex == index;
    return MaterialButton(
      minWidth: 40,
      onPressed: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 20,
            color: selected ? AppColor.primary : cs.onSurface,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: selected ? AppColor.primary : cs.onSurface,
              fontSize: 12,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

// Custom clipper for rhombus (diamond) shape
class _RhombusClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(0, size.height / 2);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// class BottomNavSt extends ConsumerStatefulWidget {
//   const BottomNavSt({Key? key}) : super(key: key);

//   @override
//   ConsumerState<BottomNavSt> createState() => _BottomNavStState();
// }

// class _BottomNavStState extends ConsumerState<BottomNavSt> {
//   int _selectedIndex = 0;
//   int _previousIndex = 0;

//   static final List<Widget> _pages = <Widget>[
//     HomeSt(),
//     Carts(),

//     Coures(),
//     Rells(),
//   ];

//   void _onItemTapped(int index) {
//     setState(() {
//       _previousIndex = _selectedIndex;
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: PageTransitionSwitcher(
//         duration: Duration(milliseconds: 400),
//         reverse: _selectedIndex < _previousIndex,
//         transitionBuilder: (child, animation, secondaryAnimation) {
//               return FadeThroughTransition(
//             animation: animation,
//             secondaryAnimation: secondaryAnimation,
//             child: child,
//                 fillColor: Theme.of(context).colorScheme.background,
//           );
//         },
//         child: _pages[_selectedIndex],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       floatingActionButton: ClipPath(
//         clipper: _RhombusClipper(),
//         child: Container(
//           width: 72,
//           height: 72,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Color(0xFF2867EC), Color(0xFF579BF8)],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//           child: FloatingActionButton(
//             backgroundColor: Colors.transparent,
//             elevation: 0,
//             onPressed: () {
//               Navigator.of(
//                 context,
//               ).push(MaterialPageRoute(builder: (_) => SerachSt()));
//             },
//             child: Icon(Icons.search, color: Colors.white),
//             tooltip: 'بحث',
//           ),
//         ),
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: Colors.white,
//         shape: const CircularNotchedRectangle(),
//         notchMargin: 8.0,
//         child: SizedBox(
//           height: 60,
//           child: Row(
//             children: <Widget>[
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   MaterialButton(
//                     minWidth: 40,
//                     onPressed: () => _onItemTapped(0),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.home,
//                           color: _selectedIndex == 0
//                               ? Color(0xff498BF4)
//                                 color: Theme.of(context).colorScheme.surface,
//                         ),
//                         Text(
//                           'الرئيسية',
//                           style: TextStyle(
//                             color: _selectedIndex == 0
//                                 ? Color(0xff498BF4)
//                                 : Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   MaterialButton(
//                     minWidth: 40,
//                     onPressed: () => _onItemTapped(1),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                                                   color: _selectedIndex == 0 ? AppColor.primary : Theme.of(context).colorScheme.onBackground,
//                           color: _selectedIndex == 1
//                               ? Color(0xff498BF4)
//                               : Colors.black,
//                         ),
//                         Text(
//                                                         ? AppColor.primary
//                                                         : Theme.of(context).colorScheme.onBackground,
//                             color: _selectedIndex == 1
//                                 ? Color(0xff498BF4)
//                                 : Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   // spacer for the center FAB
//                   MaterialButton(
//                     minWidth: 70,
//                     onPressed: () {},
//                     child: Column(
//                                                   color: _selectedIndex == 1 ? AppColor.primary : Theme.of(context).colorScheme.onBackground,
//                   ),

//                   MaterialButton(
//                     minWidth: 40,
//                     onPressed: () => _onItemTapped(2),
//                                                         ? AppColor.primary
//                                                         : Theme.of(context).colorScheme.onBackground,
//                       children: [
//                         Icon(
//                           Icons.video_collection,
//                           color: _selectedIndex == 2
//                               ? Color(0xff498BF4)
//                               : Colors.black,
//                         ),
//                         Text(
//                           'الدورات',
//                           style: TextStyle(
//                             color: _selectedIndex == 2
//                                 ? Color(0xff498BF4)
//                                 : Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   MaterialButton(
//                     minWidth: 40,
//                     onPressed: () => _onItemTapped(3),
//                     child: Column(
//                                                   color: _selectedIndex == 2 ? AppColor.primary : Theme.of(context).colorScheme.onBackground,
//                           Icons.movie,
//                           color: _selectedIndex == 3
//                               ? Color(0xff498BF4)
//                               : Colors.black,
//                         ),
//                                                         ? AppColor.primary
//                                                         : Theme.of(context).colorScheme.onBackground,
//                           style: TextStyle(
//                             color: _selectedIndex == 3
//                                 ? Color(0xff498BF4)
//                                 : Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//                                                   color: _selectedIndex == 3 ? AppColor.primary : Theme.of(context).colorScheme.onBackground,
//   }
// }

// // Custom clipper for rhombus (diamond) shape
// class _RhombusClipper extends CustomClipper<Path> {
//                                                         ? AppColor.primary
//                                                         : Theme.of(context).colorScheme.onBackground,
//     final Path path = Path();
//     path.moveTo(size.width / 2, 0);
//     path.lineTo(size.width, size.height / 2);
//     path.lineTo(size.width / 2, size.height);
//     path.lineTo(0, size.height / 2);
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
