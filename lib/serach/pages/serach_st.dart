import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';

// Provider for the selected category index
final selectedCategoryProvider = StateProvider<int>((ref) => 0);

class SerachSt extends ConsumerStatefulWidget {
  const SerachSt({super.key});

  @override
  ConsumerState<SerachSt> createState() => _SerachStState();
}

class _SerachStState extends ConsumerState<SerachSt> {
  int _selectedFilter = 0;

  // Card widget for courses (copied from Contant)
  Widget _courseItemCard({required Map<String, dynamic> course}) {
    final double rank = (course['rank'] as num).toDouble();
    final String category = course['category'] ?? '';
    final bool published = category == 'منشورة';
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
                  children: [
                    Expanded(
                      child: Text(
                        course['title'],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2866ED),
                          fontFamily: 'Droid Arabic Kufi',
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: published
                            ? Color(0xFF2ECC71)
                            : Color(0xFFFFC107).withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          color: published ? Colors.white : Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  course['caption'],
                  style: TextStyle(fontSize: 13, color: Colors.grey[700],fontFamily: 'Droid Arabic Kufi',),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                // Action row: اقرأ الآن, تحميل, المفضلة, مشاركة
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F6FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('فتح القراءة الآن')),
                              ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.chrome_reader_mode,
                                color: Color(0xFF2AA9FB),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'اقرأ الآن',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2AA9FB),
                                  fontFamily: 'Droid Arabic Kufi',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F6FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text('تحميل'))),
                          child: Column(
                            children: [
                              Icon(
                                Icons.file_download,
                                color: Color(0xFF2AA9FB),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'تحميل',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2AA9FB),
                                  fontFamily: 'Droid Arabic Kufi',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F6FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('أضيف إلى المفضلة')),
                              ),
                          child: Column(
                            children: [
                              Icon(
                                Icons.favorite_border,
                                color: Color(0xFF2AA9FB),
                              ),
                              SizedBox(height: 6),
                              Text(
                                'المفضلة',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2AA9FB),
                                  fontFamily: 'Droid Arabic Kufi',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFE8F6FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text('مشاركة'))),
                          child: Column(
                            children: [
                              Icon(Icons.share, color: Color(0xFF2AA9FB)),
                              SizedBox(height: 6),
                              Text(
                                'مشاركة',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2AA9FB),
                                  fontFamily: 'Droid Arabic Kufi',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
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
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${course['videos'] ?? 0} فيديو',
                        style: TextStyle(fontSize: 12, color: Colors.black87,fontFamily: 'Droid Arabic Kufi',),
                      ),
                    ),
                    SizedBox(width: 12),
                    Icon(Icons.access_time, size: 16, color: Colors.black54,),
                    SizedBox(width: 4),
                    Text(
                      '${course['duration']}',
                      style: TextStyle(fontSize: 13, color: Colors.black54,fontFamily: 'Droid Arabic Kufi',),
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

  final TextEditingController _searchController = TextEditingController();
  // selected category is now stored in Riverpod: selectedCategoryProvider

  Widget _categoryChip(int index, String label) {
    final int selectedCategory = ref.watch(selectedCategoryProvider);
    final bool selected = selectedCategory == index;
    return GestureDetector(
      onTap: () => ref.read(selectedCategoryProvider.notifier).state = index,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Color(0xFF2967ED) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Color(0xFFE6E6E6)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'البحث',
          style: TextStyle(color: Colors.black, fontSize: 24,fontFamily: 'Droid Arabic Kufi',),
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
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(Icons.arrow_back, color: Color(0xff2967ED)),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(top: 16, left: 16, right: 16),
          child: Column(
            children: [
              Divider(),

              // Search field
              SizedBox(
                height: 56,
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'ابحث هنا...',
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    filled: true,
                    fillColor: Colors.transparent,
                    prefixIcon: Icon(Icons.search, color: Color(0xFF2967ED)),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Edit search tapped')),
                              ),
                          icon: Icon(
                            Icons.cancel_rounded,
                            color: Color(0xFF2866ED),
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 24,
                          color: Colors.grey.shade300,
                        ),
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Filter tapped')),
                              ),
                          icon: Icon(Icons.qr_code, color: Color(0xFF2866ED)),
                        ),
                      ],
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 12,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Color(0xff2967ED)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 12),

              // Categories horizontal selector
              SizedBox(
                height: 64,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      _categoryChip(0, 'all'),
                      SizedBox(width: 8),
                      _categoryChip(1, 'الدروس'),
                      SizedBox(width: 8),
                      _categoryChip(2, 'الدورات'),
                      SizedBox(width: 8),
                      _categoryChip(3, 'الأساتذة'),
                      SizedBox(width: 8),
                      _categoryChip(5, 'المكتبة'),
                      SizedBox(width: 8),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 12),

              // Selected category title
              Align(
                alignment: Alignment.centerRight,
                child: Builder(
                  builder: (_) {
                    final int selectedCategory = ref.watch(
                      selectedCategoryProvider,
                    );
                    return Text(
                      [
                        'all',
                        'الدروس',
                        'الدورات',
                        'الأساتذة',
                        'المكتبة',
                        'الأكثر تحميلاً',
                      ][selectedCategory],
                      key: ValueKey<int>(selectedCategory),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  },
                ),
              ),

              // Category-based content (mirroring Contant)
              Builder(
                builder: (context) {
                  final int selectedCategory = ref.watch(
                    selectedCategoryProvider,
                  );
                  // الدروس (1) and الدورات (2) use the same UI as Contant's دروسي/دوراتي
                  if (selectedCategory == 1 || selectedCategory == 2) {
                    // Sample data (should be replaced with real data)
                    final List<Map<String, dynamic>> myCourses = [
                      {
                        'imagePath': 'asset/Subtract4.png',
                        'title': 'الرياضيات للمتوسط',
                        'caption':
                            'شرح مبسط لجميع دروس الرياضيات للطور المتوسط',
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
                    final filtered = myCourses.where((course) {
                      final String cat = (course['category'] ?? '').toString();
                      if (_selectedFilter == 0) return cat == 'منشورة';
                      if (_selectedFilter == 1) return cat.contains('قيد');
                      return true;
                    }).toList();
                    return Column(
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
                              onPressed: () {
                                setState(() {
                                  _selectedFilter = 0;
                                });
                              },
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
                              onPressed: () {
                                setState(() {
                                  _selectedFilter = 1;
                                });
                              },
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
                              onPressed: () {
                                setState(() {
                                  _selectedFilter = 2;
                                });
                              },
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
                        if (filtered.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0),
                            child: Center(
                              child: Text(
                                'لا توجد دورات',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          )
                        else
                          Column(
                            children: List.generate(filtered.length, (index) {
                              final course = filtered[index];
                              return _courseItemCard(course: course);
                            }),
                          ),
                      ],
                    );
                  }
                  // Reels category removed
                  return SizedBox.shrink();
                },
              ),
              Builder(
                builder: (_) {
                  final int selectedCategory = ref.watch(
                    selectedCategoryProvider,
                  );
                  if (selectedCategory == 1 || selectedCategory == 2) {
                    return SizedBox.shrink();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'الأكثر قراءة',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Droid Arabic Kufi',
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 230,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          separatorBuilder: (_, __) => SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            return _libraryItemCard(
                              context: context,
                              imagePath:
                                  'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
                              title: 'عنوان المادة ${index + 1}',
                              teacherName: 'الأستاذة ليلى',
                              teacherImage:
                                  'asset/Guy_with_key_about_to_unlock_the_phone_Illustration-removebg-preview 1.png',
                              rating: 4.8,
                              onDetail: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => DetailPage(
                                    title: 'تفاصيل المادة ${index + 1}',
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),

              Builder(
                builder: (_) {
                  final int selectedCategory = ref.watch(
                    selectedCategoryProvider,
                  );
                  if (selectedCategory == 1 || selectedCategory == 2) {
                    return SizedBox.shrink();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'الأحدث',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Droid Arabic Kufi',
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 230,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          separatorBuilder: (_, __) => SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            return _libraryItemCard(
                              context: context,
                              imagePath:
                                  'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
                              title: 'عنوان المادة ${index + 1}',
                              teacherName: 'الأستاذة ليلى',
                              teacherImage:
                                  'asset/Guy_with_key_about_to_unlock_the_phone_Illustration-removebg-preview 1.png',
                              rating: 4.8,
                              onDetail: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => DetailPage(
                                    title: 'تفاصيل المادة ${index + 1}',
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              Builder(
                builder: (_) {
                  final int selectedCategory = ref.watch(
                    selectedCategoryProvider,
                  );
                  if (selectedCategory == 1 || selectedCategory == 2) {
                    return SizedBox.shrink();
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'الأكثر تحميلاً',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Droid Arabic Kufi',
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 230,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          separatorBuilder: (_, __) => SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            // For "الأكثر تحميلاً" we pass a downloadCount so the card
                            // shows a download icon + the number instead of the detail arrow
                            final downloads =
                                1200 + index * 75; // example counts
                            return _libraryItemCard(
                              context: context,
                              imagePath:
                                  'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
                              title: 'عنوان المادة ${index + 1}',
                              teacherName: 'الأستاذة ليلى',
                              teacherImage:
                                  'asset/Guy_with_key_about_to_unlock_the_phone_Illustration-removebg-preview 1.png',
                              downloadCount: downloads,
                              onDetail: () =>
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'تنزيل المادة ${index + 1}',
                                      ),
                                    ),
                                  ),
                            );
                          },
                        ),
                      ),
                    ],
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

// Helper small card used in the 'المكتبة' horizontal list
Widget _libraryItemCard({
  required BuildContext context,
  required String imagePath,
  required String title,
  required String teacherName,
  required String teacherImage,
  double rating = 0.0,
  int? downloadCount,
  required VoidCallback onDetail,
}) {
  return SizedBox(
    width: 145,
    height: 180,
    child: Material(
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onDetail,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top image
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                imagePath,
                height: 90,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            // Content area: three rows as requested
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row 1: Title
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  // Row 2: Teacher image + name
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage: AssetImage(teacherImage),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          teacherName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // Row 3: rating on the left, icon+label on the right
                  Container(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left: rating (star + number)
                        Row(
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.amber),
                            SizedBox(width: 6),
                            Text(
                              rating > 0 ? rating.toStringAsFixed(1) : '-',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                        // Right: either a download icon + number, or detail icon + 'تفاصيل'
                        if (downloadCount != null)
                          TextButton.icon(
                            onPressed: onDetail,
                            style: TextButton.styleFrom(
                              minimumSize: Size(40, 28),
                              padding: EdgeInsets.symmetric(horizontal: 6),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            icon: Icon(
                              Icons.file_download,
                              size: 18,
                              color: Color(0xFF2866ED),
                            ),
                            label: Text(
                              downloadCount.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2866ED),
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          )
                        else
                          TextButton(
                            onPressed: onDetail,
                            style: TextButton.styleFrom(
                              minimumSize: Size(40, 28),
                              padding: EdgeInsets.symmetric(horizontal: 6),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'تفاصيل',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2866ED),
                                    fontFamily: 'Droid Arabic Kufi',
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: Color(0xFF2866ED),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class DetailPage extends StatelessWidget {
  final String title;
  final String imagePath;
  final String teacherName;
  final String teacherImage;
  final double rating; // e.g. 4.5
  final int pages;
  final String language;

  const DetailPage({
    Key? key,
    required this.title,
    this.imagePath =
        'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
    this.teacherName = 'الأستاذة ليلى',
    this.teacherImage = 'asset/Ellipse 1923.png',
    this.rating = 4.8,
    this.pages = 120,
    this.language = 'العربية',
  }) : super(key: key);

  Widget _buildStars(double rating) {
    final full = rating.floor();
    final hasHalf = (rating - full) >= 0.5;
    // Use slightly smaller stars and tighter spacing for compact layout
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < full) return Icon(Icons.star, size: 14, color: Colors.amber);
        if (i == full && hasHalf)
          return Icon(Icons.star_half, size: 14, color: Colors.amber);
        return Icon(Icons.star_border, size: 14, color: Colors.amber);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        imagePath,
                        width: 120,
                        height: 160,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Column(
                    children: [
                      // Top row: title+teacher on the left, image on the right
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                title,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    teacherName,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(width: 30),
                                  CircleAvatar(
                                    radius: 18,
                                    backgroundImage: AssetImage(teacherImage),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          _buildStars(rating),
                          SizedBox(width: 6),
                          Text(
                            rating.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Pages row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(
                            Icons.menu_book,
                            size: 16,
                            color: Colors.grey[700],
                          ),
                          SizedBox(width: 6),
                          Text(
                            '$pages صفحة',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Droid Arabic Kufi',
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      // Language row
                      Row(
                        children: [
                          Icon(
                            Icons.language,
                            size: 16,
                            color: Colors.grey[700],
                          ),
                          SizedBox(width: 6),
                          Text(
                            language,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Droid Arabic Kufi',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F6FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('فتح القراءة الآن')),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.chrome_reader_mode,
                              color: Color(0xFF2AA9FB),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'اقرأ الآن',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2AA9FB),
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F6FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('تحميل'))),
                        child: Column(
                          children: [
                            Icon(Icons.file_download, color: Color(0xFF2AA9FB)),
                            SizedBox(height: 6),
                            Text(
                              'تحميل',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2AA9FB),
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F6FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('أضيف إلى المفضلة')),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.favorite_border,
                              color: Color(0xFF2AA9FB),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'المفضلة',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2AA9FB),
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFE8F6FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('مشاركة'))),
                        child: Column(
                          children: [
                            Icon(Icons.share, color: Color(0xFF2AA9FB)),
                            SizedBox(height: 6),
                            Text(
                              'مشاركة',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2AA9FB),
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              // First horizontal row of related items
              SizedBox(
                height: 230,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  separatorBuilder: (_, __) => SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return _libraryItemCard(
                      context: context,
                      imagePath:
                          'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
                      title: 'مادة مشابهة ${index + 1}',
                      teacherName: teacherName,
                      teacherImage: teacherImage,
                      rating: rating,
                      onDetail: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailPage(title: 'تفاصيل المادة ${index + 1}'),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 12),
              // Second horizontal row of related/downloaded items
              SizedBox(
                height: 230,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  separatorBuilder: (_, __) => SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final downloads = 1200 + index * 75; // example counts
                    return _libraryItemCard(
                      context: context,
                      imagePath:
                          'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
                      title: 'الأكثر تحميلاً ${index + 1}',
                      teacherName: teacherName,
                      teacherImage: teacherImage,
                      downloadCount: downloads,
                      onDetail: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('تنزيل المادة ${index + 1}'),
                            ),
                          ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Helper small card used in the 'المكتبة' horizontal list
// (Move this to top-level, outside the class)
Widget _libraryItemCard1({
  required BuildContext context,
  required String imagePath,
  required String title,
  required String teacherName,
  required String teacherImage,
  double rating = 0.0,
  int? downloadCount,
  required VoidCallback onDetail,
}) {
  return SizedBox(
    width: 145,
    height: 180,
    child: Material(
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onDetail,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top image
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                imagePath,
                height: 90,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            // Content area: three rows as requested
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row 1: Title
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),

                  // Row 2: Teacher image + name
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage: AssetImage(teacherImage),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          teacherName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Row 3: rating on the left, icon+label on the right
                  Container(
                    width: double.infinity,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left: rating (star + number)
                        Row(
                          children: [
                            Icon(Icons.star, size: 16, color: Colors.amber),
                            SizedBox(width: 6),
                            Text(
                              rating > 0 ? rating.toStringAsFixed(1) : '-',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),

                        // Right: either a download icon + number, or detail icon + 'تفاصيل'
                        if (downloadCount != null)
                          TextButton.icon(
                            onPressed: onDetail,
                            style: TextButton.styleFrom(
                              minimumSize: Size(40, 28),
                              padding: EdgeInsets.symmetric(horizontal: 6),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            icon: Icon(
                              Icons.file_download,
                              size: 18,
                              color: Color(0xFF2866ED),
                            ),
                            label: Text(
                              downloadCount.toString(),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2866ED),
                              ),
                            ),
                          )
                        else
                          TextButton(
                            onPressed: onDetail,
                            style: TextButton.styleFrom(
                              minimumSize: Size(40, 28),
                              padding: EdgeInsets.symmetric(horizontal: 6),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'تفاصيل',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF2866ED),
                                    fontFamily: 'Droid Arabic Kufi',
                                  ),
                                ),
                                SizedBox(width: 6),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                  color: Color(0xFF2866ED),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class DetailPage2 extends StatelessWidget {
  final String title;

  final String imagePath;
  final String teacherName;
  final String teacherImage;
  final double rating; // e.g. 4.5
  final int pages;
  final String language;

  const DetailPage2({
    Key? key,
    required this.title,
    this.imagePath =
        'asset/Check_out_gauthp_s_new_book_cover_from_99designs-removebg-preview 8.png',
    this.teacherName = 'الأستاذة ليلى',
    this.teacherImage = 'assetEllipse 192.png',
    this.rating = 4.8,
    this.pages = 120,
    this.language = 'العربية',
  }) : super(key: key);

  Widget _buildStars(double rating) {
    final full = rating.floor();
    final hasHalf = (rating - full) >= 0.5;
    // Use slightly smaller stars and tighter spacing for compact layout
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < full) return Icon(Icons.star, size: 14, color: Colors.amber);
        if (i == full && hasHalf)
          return Icon(Icons.star_half, size: 14, color: Colors.amber);
        return Icon(Icons.star_border, size: 14, color: Colors.amber);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  imagePath,
                  width: 120,
                  height: 160,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 20),

            Column(
              children: [
                // Top row: title+teacher on the left, image on the right
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Droid Arabic Kufi',
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              teacherName,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(width: 30),
                            CircleAvatar(
                              radius: 18,
                              backgroundImage: AssetImage(teacherImage),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                // Action row: اقرأ الآن, تحميل, المفضلة, مشاركة
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('فتح القراءة الآن')),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.chrome_reader_mode,
                              color: Color(0xFF2866ED),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'اقرأ الآن',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('تحميل'))),
                        child: Column(
                          children: [
                            Icon(Icons.file_download, color: Color(0xFF2866ED)),
                            SizedBox(height: 6),
                            Text(
                              'تحميل',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('أضيف إلى المفضلة')),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.favorite_border,
                              color: Color(0xFF2866ED),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'المفضلة',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('مشاركة'))),
                        child: Column(
                          children: [
                            Icon(Icons.share, color: Color(0xFF2866ED)),
                            SizedBox(height: 6),
                            Text(
                              'مشاركة',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                fontFamily: 'Droid Arabic Kufi',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8),

                Row(
                  children: [
                    _buildStars(rating),
                    SizedBox(width: 6),
                    Text(
                      rating.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8),

                // Pages row
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(Icons.menu_book, size: 16, color: Colors.grey[700]),
                    SizedBox(width: 6),
                    Text(
                      '$pages صفحة',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8),

                // Language row
                Row(
                  children: [
                    Icon(Icons.language, size: 16, color: Colors.grey[700]),
                    SizedBox(width: 6),
                    Text(
                      language,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Droid Arabic Kufi',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
