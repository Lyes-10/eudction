import 'package:animations/animations.dart';
import 'package:eduction/Auth/pages/congration.dart';
import 'package:eduction/core/ui/Button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Usercategories extends ConsumerStatefulWidget {
  const Usercategories({super.key});

  @override
  ConsumerState<Usercategories> createState() => _UsercategoriesState();
}

class _UsercategoriesState extends ConsumerState<Usercategories> {
  int? _selectedIndex;
  int? _selectedRankIndex;
  final List<Map<String, dynamic>> _subjects = [
    {'label': 'الرياضيات', 'icon': Icons.calculate},
    {'label': 'الفيزياء', 'icon': Icons.science},
    {'label': 'اللغات', 'icon': Icons.info},
    {'label': 'علوم الطبيعة', 'icon': Icons.eco},
  ];
  final List<Map<String, dynamic>> _schoolRanks = [
    {'label': 'رياض أطفال', 'icon': Icons.child_care},
    {'label': 'ابتدائي', 'icon': Icons.menu_book},
    {'label': 'متوسط', 'icon': Icons.auto_stories},
    {'label': 'ثانوي', 'icon': Icons.book_outlined},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 50, right: 20, left: 20),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Color(0xffF0F4FF),
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_back, color: Color(0xff2967ED)),
                ),
              ),
            ),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'حدد مجالك التعليمي ',
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff2967ED),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'اختر المواد التي تدرّسها والأطوار الدراسية المناسبة لك.',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'اختيار التخصص / المادة',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [_subjectContainer(0), _subjectContainer(1)],
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [_subjectContainer(2), _subjectContainer(3)],
                  ),
                  SizedBox(height: 24),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        // TODO: Add logic to show add subject modal
                      },
                      child: Container(
                        width: 170,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'إضافة مادة أخرى',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Color(0xff2967ED),
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(
                              Icons.edit,
                              size: 28,
                              color: Color(0xff2967ED),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'حدد الأطوار الدراسية التي تدرسها',
                style: GoogleFonts.poppins(fontSize: 20, color: Colors.black),
              ),
            ),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_schoolRankContainer(0), _schoolRankContainer(1)],
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_schoolRankContainer(2), _schoolRankContainer(3)],
            ),
            SizedBox(height: 24),
            CommonButton(
              text: 'تأكيد ومتابعة',
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: Duration(milliseconds: 500),
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        Material(
                          color: Colors.transparent,
                          child: FadeThroughTransition(
                            animation: animation,
                            secondaryAnimation: secondaryAnimation,
                            child: Congration(),
                          ),
                        ),
                  ),
                );
              },
              icon: Icon(Icons.arrow_circle_right_sharp, color: Colors.white),
              background: Color(0xff2967ED),
              borderRadius: 20,
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for subject container
  Widget _subjectContainer(int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        width: 170,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xff2866ED) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _subjects[index]['label'],
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: isSelected ? Colors.white : Color(0xff2967ED),
              ),
            ),
            SizedBox(width: 10),
            Icon(
              _subjects[index]['icon'],
              size: 28,
              color: isSelected ? Colors.white : Color(0xff2967ED),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget for school rank container
  Widget _schoolRankContainer(int index) {
    final isSelected = _selectedRankIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRankIndex = index;
        });
      },
      child: Container(
        width: 170,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xff2866ED) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _schoolRanks[index]['label'],
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: isSelected ? Colors.white : Color(0xff2967ED),
              ),
            ),
            SizedBox(width: 10),
            Icon(
              _schoolRanks[index]['icon'],
              size: 28,
              color: isSelected ? Colors.white : Color(0xff2967ED),
            ),
          ],
        ),
      ),
    );
  }
}
