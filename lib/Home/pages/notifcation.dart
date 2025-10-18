import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class Notifcation extends ConsumerStatefulWidget {
  const Notifcation({super.key});

  @override
  ConsumerState<Notifcation> createState() => _NotifcationState();
}

class _NotifcationState extends ConsumerState<Notifcation> {
  // Sample grouped notifications
  final List<Map<String, dynamic>> _groups = [
    {
      'label': 'اليوم',
      'date': DateTime.now(),
      'items': [
        {'title': 'مهمة جديدة', 'subtitle': 'تمت إضافة مهمة جديدة في الدورة'},
        {
          'title': 'تعليق على درسك',
          'subtitle': 'تم إرسال تعليق على درس الرياضيات',
        },
        {
          'title': 'تم قبول بطاقتك',
          'subtitle': 'تمت الموافقة على بطاقتك من قبل المشرف',
        },
      ],
    },
    {
      'label': '25/8/2025',
      'date': DateTime(2025, 8, 25),
      'items': List.generate(4, (i) {
        return {
          'title': 'إشعار ${i + 1}',
          'subtitle': 'وصف قصير للإشعار رقم ${i + 1}',
        };
      }),
    },
  ];

  Widget _notificationItem({required String title, required String subtitle}) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0xFFEDF5FF), // updated container background
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          // Icon on the right
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Color(0xffF0F4FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.notifications, color: Color(0xff2967ED)),
          ),
          SizedBox(width: 12),
          // Title and subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الإشعارات',
          style: TextStyle(color: Colors.black, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Color(0xffF0F4FF),
          ),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.arrow_back, color: Color(0xff2967ED)),
          ),
        ),
      ),
      body: Container(
        color: Color(0xffFAFBFF),
        child: Builder(
          builder: (context) {
            final total = _groups.fold<int>(
              0,
              (acc, g) => acc + (g['items'] as List).length,
            );
            if (total == 0) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('asset/Vector.png', width: 180, height: 180),
                    SizedBox(height: 16),
                    Text(
                      'لا توجد إشعارات حالياً',
                      style: TextStyle(fontSize: 18, color: Colors.black54),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 12),
              itemCount: _groups.length,
              itemBuilder: (context, gIndex) {
                final group = _groups[gIndex];
                final items = (group['items'] as List)
                    .cast<Map<String, dynamic>>();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${group['label']}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xFF2866ED),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              '${items.length} إشعارات',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // notifications for this group
                    ...items
                        .map(
                          (it) => _notificationItem(
                            title: it['title'],
                            subtitle: it['subtitle'],
                          ),
                        )
                        .toList(),
                    SizedBox(height: 8),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
