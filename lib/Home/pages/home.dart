import 'package:eduction/core/ui/Text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'notifcation.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<Home> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
  Widget _levelCard({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Icon in blue circle, outside the card
        SizedBox(width: 8),
        Expanded(
          child: Container(
            constraints: BoxConstraints(maxWidth: 340, minHeight: 56),
            margin: EdgeInsets.only(left: 0),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.10),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              textDirection: TextDirection.rtl,
              children: [
                // Text in the center
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      style: AppStyles.head.copyWith(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                // Arrow on the left
                Icon(Icons.arrow_back_ios, color: Colors.white, size: 22),
              ],
            ),
          ),
        ),
        SizedBox(width: 8),
        CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: Icon(icon, color: Colors.white, size: 28),
        ),
      ],
    );
  }

  Widget _courseCard({
    required String imagePath,
    required String title,
    required String caption,
    required double rank,
    required int videos,
    required String doctor,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              imagePath,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppStyles.head.copyWith(
                    fontSize: 18,
                    color: Color(0xFF2967ED),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  caption,
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Row(
                      children: List.generate(5, (i) {
                        if (rank >= i + 1) {
                          return Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                          );
                        } else if (rank > i && rank < i + 1) {
                          return Icon(
                            Icons.star_half,
                            color: Colors.amber,
                            size: 18,
                          );
                        } else {
                          return Icon(
                            Icons.star_border,
                            color: Colors.amber,
                            size: 18,
                          );
                        }
                      }),
                    ),
                    SizedBox(width: 8),
                    Text(
                      rank.toString(),
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                    SizedBox(width: 16),
                    Icon(
                      Icons.play_circle_outline,
                      size: 18,
                      color: Color(0xFF2967ED),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '$videos فيديو',
                      style: TextStyle(fontSize: 13, color: Colors.black),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  doctor,
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF2967ED),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  final List<Map<String, dynamic>> _courses = [
    {
      'imagePath': 'asset/Subtract.png',
      'title': 'الرياضيات للمتوسط',
      'caption': 'شرح مبسط لجميع دروس الرياضيات للطور المتوسط',
      'rank': 3.5,
      'videos': 24,
      'doctor': 'د. أحمد علي',
    },
    {
      'imagePath': 'asset/Subtract.png',
      'title': 'اللغة العربية للثانوي',
      'caption': 'دروس شاملة في الأدب والنحو للثانوي',
      'rank': 4.0,
      'videos': 18,
      'doctor': 'د. سمية يوسف',
    },
    {
      'imagePath': 'asset/Subtract.png',
      'title': 'العلوم للابتدائي',
      'caption': 'تجارب علمية ممتعة ومبسطة للأطفال',
      'rank': 4.5,
      'videos': 30,
      'doctor': 'د. خالد منصور',
    },
    {
      'imagePath': 'asset/Subtract.png',
      'title': 'الفيزياء للجامعي',
      'caption': 'محاضرات متقدمة في الفيزياء الحديثة',
      'rank': 5.0,
      'videos': 12,
      'doctor': 'د. ليلى عبد الله',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(right: 20, left: 20, top: 50),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset('asset/Ellipse 192.png'),
                      SizedBox(width: 10),

                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Color(0XFFF5F7FF),
                        ),
                        child: IconButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => Notifcation()),
                            );
                          },
                          icon: Icon(
                            Icons.notifications_none,
                            size: 30,
                            color: Color(0XFF2967ED),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'مرحبًا أستاذ أحمد 👋',
                    style: AppStyles.head.copyWith(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 30),
                           Builder(
                builder: (context) {
                  final double availableWidth =
                      MediaQuery.of(context).size.width - 40;
                  final double smallCardWidth = (availableWidth * 0.5).clamp(
                    120.0,
                    180.0,
                  );
                  final double mainImageHeight = (availableWidth * 0.45).clamp(
                    140.0,
                    220.0,
                  );
                  final double textColumnWidth =
                      availableWidth; // Use full width for better text display

                  return Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset(
                          'asset/Subtract1.png',
                          fit: BoxFit.cover,
                          height: mainImageHeight,
                          width: availableWidth,
                        ),
                      ),
                      // Main text content aligned to the top right with padding from left
                      Positioned(
                        top: 16,
                        right: 16,
                        left: 16, // Added left padding
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'مرحبًا بك في عالم المعرفة ✨🎓',
                              style: AppStyles.head.copyWith(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.right,
                            ),
                            SizedBox(height: 6),
                            Text(
                              'في أي وقت وفي أي مكان,',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.right,
                            ),
                            SizedBox(height: 4),
                            Text(
                              'اكتشف الدروس والدورات المناسبة لمستواك الدراسي، مع مكتبة شاملة وطرق تعليم ممتعة',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white.withOpacity(0.95),
                                height: 1.3,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                              textAlign: TextAlign.right,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      // Positioned the "Add new lesson" card at the bottom left
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: GestureDetector(
                          onTap: () {
                            // Add your navigation or action here
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(20),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(20),
                                topRight: Radius.circular(16),
                              ),
                              child: Container(
                                width: smallCardWidth,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.add_circle_outline,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    SizedBox(width: 6),
                                    Flexible(
                                      child: Text(
                                        'أضف درسًا جديدًا الآن',
                                        style: AppStyles.head.copyWith(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              // Stack(
              //   children: [
              //     ClipRRect(
              //       borderRadius: BorderRadius.circular(20),
              //       child: Image.asset(
              //         'asset/Subtract1.png',
              //         fit: BoxFit.cover,
              //         height: 130,
              //         width: 356,
              //       ),
              //     ),
              //     // Positioned the last image at the bottom left of the main image
              //     Positioned(
              //       left: 0,
              //       bottom: 0,
              //       child: SizedBox(
              //         width: 180, // Adjust width as needed for your image
              //         child: Stack(
              //           children: [
              //             ClipRRect(
              //               borderRadius: BorderRadius.only(
              //                 bottomLeft: Radius.circular(20),
              //                 topRight: Radius.circular(16),
              //               ),
              //               child: Image.asset(
              //                 'asset/Rectangle 1436.png',

              //                 width: 180,
              //                 fit: BoxFit.cover,
              //               ),
              //             ),
              //             Padding(
              //               padding: const EdgeInsets.only(left: 12, top: 5),
              //               child: Align(
              //                 alignment: Alignment.bottomLeft,
              //                 child: Row(
              //                   mainAxisSize: MainAxisSize.min,
              //                   children: [
              //                     Icon(
              //                       Icons.add_circle_outline,
              //                       color: Colors.white,
              //                       size: 24,
              //                     ),
              //                     SizedBox(width: 6),
              //                     Text(
              //                       'أضف درسًا جديدًا الآن',
              //                       style: AppStyles.head.copyWith(
              //                         fontSize: 14,
              //                         color: Colors.white,
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ),

              //     Align(
              //       alignment: Alignment.topRight,
              //       child: Container(
              //         margin: EdgeInsets.only(top: 5, right: 10),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.end,
              //           children: [
              //             Align(
              //               alignment: Alignment.centerRight,
              //               child: Text(
              //                 '🎓✨ مرحبًا بك في عالم المعرفة ',
              //                 style: AppStyles.head.copyWith(
              //                   fontSize: 24,
              //                   color: Colors.white,
              //                 ),
              //               ),
              //             ),
              //             SizedBox(height: 10),
              //             Align(
              //               alignment: Alignment.centerRight,
              //               child: Text(
              //                 'في أي وقت وفي أي مكان,',
              //                 style: TextStyle(
              //                   fontSize: 16,
              //                   color: Colors.white,
              //                 ),
              //               ),
              //             ),
              //             Align(
              //               alignment: Alignment.centerRight,
              //               child: Text(
              //                 'اكتشف الدروس والدورات المناسبة لمستواك الدراسي، مع مكتبة شاملة وطرق تعليم ممتعة.',
              //                 style: TextStyle(
              //                   fontSize: 8,
              //                   color: Colors.white,
              //                 ),
              //                 textAlign: TextAlign.center,
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              SizedBox(height: 30),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'الأطوار الدراسية',
                    style: AppStyles.head.copyWith(fontSize: 20),
                  ),
                ],
              ),
              SizedBox(height: 16),
              // Education levels row
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _levelCard(
                    icon: Icons.child_care,
                    label: 'التحضيري',
                    color: Color(0xFF2967ED),
                  ),
                  SizedBox(height: 16),
                  _levelCard(
                    icon: Icons.school,
                    label: 'الابتدائي',
                    color: Color(0xFF2967ED),
                  ),
                  SizedBox(height: 16),
                  _levelCard(
                    icon: Icons.menu_book,
                    label: 'المتوسط',
                    color: Color(0xFF2967ED),
                  ),
                  SizedBox(height: 16),
                  _levelCard(
                    icon: Icons.auto_stories,
                    label: 'الثانوي',
                    color: Color(0xFF2967ED),
                  ),
                  SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'دورات مقترحة',
                        style: AppStyles.head.copyWith(fontSize: 20),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  // Example Course Cards with ListView.builder
                  // Render course cards inline so the whole page scrolls as one
                  Column(
                    children: List.generate(_courses.length, (index) {
                      final course = _courses[index];
                      return _courseCard(
                        imagePath: course['imagePath'],
                        title: course['title'],
                        caption: course['caption'],
                        rank: course['rank'],
                        videos: course['videos'],
                        doctor: course['doctor'],
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
