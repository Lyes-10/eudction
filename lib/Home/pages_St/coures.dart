import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Coures extends ConsumerStatefulWidget {
  const Coures({Key? key}) : super(key: key);

  @override
  ConsumerState<Coures> createState() => _CouresState();
}

class _CouresState extends ConsumerState<Coures> {
  int _selectedFilter = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _myCourses = [
    {
      'imagePath': 'asset/Subtract4.png',
      'title': 'الرياضيات للمتوسط',
      'caption': 'شرح مبسط لجميع دروس الرياضيات للطور المتوسط',
      'rank': 4.0,
      'duration': '1:20',
      'videos': 12,
      'category': 'منشورة',
    },
    {
      'imagePath': 'asset/Subtract.png',
      'title': 'العلوم للابتدائي',
      'caption': 'تجارب علمية ممتعة ومبسطة للأطفال',
      'rank': 3.5,
      'duration': '0:45',
      'videos': 8,
      'category': 'قيد المراجعة',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _courseItemCard({required Map<String, dynamic> course}) {
    final double rank = (course['rank'] as num).toDouble();
    final String category = course['category'] ?? '';
    final bool hideRank = category.contains('قيد');

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              course['imagePath'],
              width: 90,
              height: 90,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        course['title'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8),
                    // category badge
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: category == 'منشورة'
                            ? Colors.green.shade50
                            : Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  course['caption'],
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    if (!hideRank) ...[
                      Row(
                        children: List.generate(5, (i) {
                          if (rank >= i + 1)
                            return Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 16,
                            );
                          if (rank > i && rank < i + 1)
                            return Icon(
                              Icons.star_half,
                              color: Colors.amber,
                              size: 16,
                            );
                          return Icon(
                            Icons.star_border,
                            color: Colors.amber,
                            size: 16,
                          );
                        }),
                      ),
                      SizedBox(width: 8),
                      Text(rank.toString(), style: TextStyle(fontSize: 13)),
                      SizedBox(width: 10),
                    ],
                    // For دوراتي we show videos count badge too
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${course['videos'] ?? 0} فيديو',
                        style: TextStyle(fontSize: 12, color: Colors.black87),
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.access_time, size: 16, color: Colors.black54),
                    SizedBox(width: 4),
                    Text(
                      '${course['duration']}',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                  ],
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
    final filtered = _myCourses.where((course) {
      final String cat = (course['category'] ?? '').toString();
      if (_selectedFilter == 0) return cat == 'منشورة';
      if (_selectedFilter == 1) return cat.contains('قيد');
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('دوراتي', style: TextStyle(color: Colors.black,fontFamily: 'Droid Arabic Kufi',)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: _selectedFilter == 0
                          ? Color(0xFF2866ED)
                          : Colors.transparent,
                      foregroundColor: _selectedFilter == 0
                          ? Colors.white
                          : Colors.black,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => setState(() => _selectedFilter = 0),
                    child: Text(
                      'منشورة',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: _selectedFilter == 1
                          ? Color(0xFF2866ED)
                          : Colors.transparent,
                      foregroundColor: _selectedFilter == 1
                          ? Colors.white
                          : Colors.black,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => setState(() => _selectedFilter = 1),
                    child: Text(
                      'قيد المراجعة',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: _selectedFilter == 2
                          ? Color(0xFF2866ED)
                          : Colors.transparent,
                      foregroundColor: _selectedFilter == 2
                          ? Colors.white
                          : Colors.black,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () => setState(() => _selectedFilter = 2),
                    child: Text(
                      'الكل',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Builder(
                builder: (_) {
                  if (filtered.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: Center(child: Text('لا توجد دورات')),
                    );
                  }

                  return Column(
                    children: List.generate(
                      filtered.length,
                      (index) => _courseItemCard(course: filtered[index]),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
