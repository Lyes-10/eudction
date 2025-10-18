import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:eduction/core/ui/config/AppColor.dart';
import 'dart:math';

// Simple luminance check to decide if white text is needed on a background color.
bool useWhiteForeground(Color backgroundColor) {
  return backgroundColor.computeLuminance() < 0.5;
}

class Contant extends ConsumerStatefulWidget {
  const Contant({Key? key}) : super(key: key);

  @override
  ConsumerState<Contant> createState() => _ContantState();
}

class _ContantState extends ConsumerState<Contant> {
  int _selectedAction = 0; // default to 'دوراتي'
  bool _fabOpen = false;
  int _selectedFilter = 0;
  final TextEditingController _searchController = TextEditingController();
  final Random _rng = Random();
  List<Color> _cardsColors = [Colors.white, Colors.white, Colors.white];

  // Generate three random but fixed colors for the tiles.
  void _generateCardsColors() {
    setState(() {
      // generate four random colors
      _cardsColors = List.generate(4, (_) {
        return Color.fromARGB(
          255,
          _rng.nextInt(200) + 30,
          _rng.nextInt(200) + 30,
          _rng.nextInt(200) + 30,
        );
      });
    });
  }

  // sample courses data (used by دروسي/دوراتي list)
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
                          color: AppColor.primary,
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
                  style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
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
                    if (_selectedAction == 1) ...[
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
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
                    ],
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

  // Grid tile used for بطاقاتي 2x2 grid
  Widget _cardGridTile({
    required Color color,
    required int count,
    required int index,
  }) {
    return Container(
      width: 200,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Stack(
        children: [
          // folder icon top-right
          Positioned(
            top: 8,
            right: 8,
            child: Icon(Icons.folder, color: Color(0xffFFB400)),
          ),
          // left back-arrow inside a small container
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              child: IconButton(
                padding: EdgeInsets.all(6),
                constraints: BoxConstraints(minWidth: 32, minHeight: 32),
                icon: Icon(
                  Icons.arrow_back,
                  size: 18,
                  color: Color(0xffFFB400),
                ),
                onPressed: () {
                  // tile-specific back action (placeholder)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Back pressed on tile ${index + 1}'),
                    ),
                  );
                },
              ),
            ),
          ),
          // center title
          Center(
            child: Text(
              'بطاقة ${index + 1}',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // count button on the right-bottom
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '6',

                style: TextStyle(
                  color: Color(0xffFFB400),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionCard({
    required int index,
    IconData? icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    final bool selected = _selectedAction == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedAction = index;
        });
        onTap();
      },
      child: Container(
        width: 110,
        height: 50,
        padding: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? Color(0xFF2967ED) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Color(0xFFE6E6E6)),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Color(0x292967ED),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 1),
                  ),
                ],
        ),
        child: icon == null
            ? Center(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : Colors.black,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: selected ? Colors.white : color, size: 18),
                  SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isCardsCategory = _selectedAction == 2;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'محتواي',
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
      body: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Horizontal action cards (RTL)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        _actionCard(
                          index: 0,
                          label: 'دروسي',
                          color: Color(0xFF2967ED),
                          onTap: () {},
                        ),
                        SizedBox(width: 8),
                        _actionCard(
                          index: 1,
                          label: 'دوراتي',
                          color: Color(0xFF56CCF2),
                          onTap: () {},
                        ),
                        SizedBox(width: 8),
                        _actionCard(
                          index: 2,
                          label: 'بطاقاتي',
                          color: Color(0xFFF6C358),
                          onTap: () {
                            _generateCardsColors();
                          },
                        ),
                        SizedBox(width: 8),
                        _actionCard(
                          index: 3,
                          label: 'ريلز',
                          color: Color(0xFFFF6B6B),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  // Dynamic area: changes when an action card is selected.
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _selectedActionDisplay(),
                  ),
                  // Show search, filters and course list only for دروسي/dوراتي
                  if (_selectedAction == 0 || _selectedAction == 1) ...[
                    SizedBox(height: 12),
                    // Search bar (taller, transparent fill)
                    SizedBox(
                      height: 56,
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'ابحث هنا...',
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          filled: true,
                          fillColor: Colors.transparent,
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color(0xFF2967ED),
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
                    // Filter buttons aligned to the right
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
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    // My courses list (filtered by the selected filter button)
                    Builder(
                      builder: (_) {
                        final filtered = _myCourses.where((course) {
                          final String cat = (course['category'] ?? '')
                              .toString();
                          if (_selectedFilter == 0) return cat == 'منشورة';
                          if (_selectedFilter == 1) return cat.contains('قيد');
                          return true; // _selectedFilter == 2 -> show all
                        }).toList();

                        if (filtered.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0),
                            child: Center(
                              child: Text(
                                'لا توجد دورات',
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                            ),
                          );
                        }

                        return Column(
                          children: List.generate(filtered.length, (index) {
                            final course = filtered[index];
                            return _courseItemCard(course: course);
                          }),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Stack(
        children: [
          if (isCardsCategory)
            Positioned(
              bottom: 70,
              right: 0,
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 260),
                switchInCurve: Curves.easeOutBack,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  final offset = Tween<Offset>(
                    begin: Offset(0, 0.35),
                    end: Offset(0, 0),
                  ).animate(animation);
                  return SlideTransition(
                    position: offset,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: _fabOpen
                    ? Column(
                        key: ValueKey('fab_menu'),
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: 30,
                                width: 130,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Color(0xffF0F4FF),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'إنشاء مجلد جديد',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff2866ED),
                                  ),
                                ),
                              ),

                              FloatingActionButton(
                                heroTag: 'folder1',
                                mini: true,
                                backgroundColor: Color(0xffF0F4FF),
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => CreateFolderPage(),
                                    ),
                                  );
                                },
                                child: Icon(
                                  Icons.folder,
                                  color: Color(0xff2866ED),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                height: 30,
                                width: 130,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Color(0xffF0F4FF),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'إنشاء مجلد جديد',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff2866ED),
                                  ),
                                ),
                              ),
                              FloatingActionButton(
                                heroTag: 'folder2',
                                mini: true,
                                backgroundColor: Color(0xffF0F4FF),
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) => CreateFolderPage(),
                                    ),
                                  );
                                },
                                child: Icon(
                                  Icons.folder,
                                  color: Color(0xff2866ED),
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    : SizedBox(
                        key: ValueKey('fab_closed'),
                        width: 1,
                        height: 1,
                      ),
              ),
            ),
          Positioned(
            bottom: 0,
            right: 0,
            child: FloatingActionButton(
              onPressed: () {
                if (isCardsCategory) {
                  setState(() {
                    _fabOpen = !_fabOpen;
                  });
                } else {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => Course()));
                }
              },
              backgroundColor: Color(0xFF2967ED),
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 200),
                child: isCardsCategory && _fabOpen
                    ? Icon(
                        Icons.close,
                        key: ValueKey('close'),
                        color: Colors.white,
                      )
                    : Icon(
                        Icons.add,
                        key: ValueKey('add'),
                        color: Colors.white,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Helper display method for the action selection area.
  Widget _selectedActionDisplay() {
    // Use the existing _selectedAction field to decide what to show.
    switch (_selectedAction) {
      case 0:
      case 1: // دروسي uses the same UI as دوراتي
        return Container(
          key: const ValueKey(0),
          padding: const EdgeInsets.all(12),
        );
      case 2:
        // بطاقاتي: show three fixed random colored tiles side-by-side
        return Container(
          key: const ValueKey(2),
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(3, (i) {
                  final color = _cardsColors.length > i
                      ? _cardsColors[i]
                      : Colors.grey[200]!;
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 6),
                      height: 110,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'بطاقة ${i + 1}',
                          style: TextStyle(
                            color: useWhiteForeground(color)
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      _generateCardsColors();
                    },
                    child: Text(
                      'ألبوم بطاقات',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              // New 2x2 grid of containers (4 items, 2 per row)
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                children: List.generate(4, (i) {
                  final color = i < _cardsColors.length
                      ? _cardsColors[i]
                      : Colors.grey[200]!;
                  final count = [
                    3,
                    5,
                    2,
                    4,
                  ][i]; // example counts; adjust as needed
                  return _cardGridTile(color: color, count: count, index: i);
                }),
              ),
            ],
          ),
        );
      case 3:
        // ريلز: grid with 2 items per row
        return Container(
          key: const ValueKey(3),
          padding: const EdgeInsets.all(12),
          child: Builder(
            builder: (context) {
              final images = [
                'asset/Rectangle 1400.png',
                'asset/Rectangle 1394.png',
                'asset/Rectangle 1394.png',
                'asset/Rectangle 1394.png',
              ];
              final questions = [
                'ما رأيك في هذا المقطع؟',
                'هل تريد متابعة المزيد من مثل هذا؟',
                'هل كان الشرح واضحًا لك؟',
                'هل تود متابعة صاحب المقطع؟',
              ];

              return GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                // make tiles taller
                childAspectRatio: 0.7,
                children: List.generate(images.length, (i) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                          child: Image.asset(
                            images[i % images.length],
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                questions[i % questions.length],
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),

                              // icon row: comments, views, share
                              Row(
                                textDirection: TextDirection.rtl,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.comment,
                                        size: 16,
                                        color: Colors.grey[700],
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        '12',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: 12),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.remove_red_eye,
                                        size: 16,
                                        color: Colors.grey[700],
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        '345',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  IconButton(
                                    onPressed: () {},
                                    icon: Icon(
                                      Icons.share,
                                      size: 18,
                                      color: Color(0xFF2866ED),
                                    ),
                                    padding: EdgeInsets.zero,
                                    constraints: BoxConstraints(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              );
            },
          ),
        );
      default:
        return Container(
          key: const ValueKey(-1),
          padding: const EdgeInsets.all(12),
          child: const Text('اختر صنفاً'),
        );
    }
  }
}

class Course extends ConsumerStatefulWidget {
  const Course({Key? key}) : super(key: key);

  @override
  ConsumerState<Course> createState() => _CourseState();
}

class _CourseState extends ConsumerState<Course> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}

// Simple page used to create a new folder. Keeps UX minimal so it's easy to
// expand later (name input, optional description, and save button).
class CreateFolderPage extends StatefulWidget {
  const CreateFolderPage({Key? key}) : super(key: key);

  @override
  State<CreateFolderPage> createState() => _CreateFolderPageState();
}

class _CreateFolderPageState extends State<CreateFolderPage> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إنشاء مجلد'),
        backgroundColor: Color(0xFF2967ED),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'اسم المجلد',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF2967ED),
              ),
              onPressed: () {
                final name = _nameController.text.trim();
                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('الرجاء إدخال اسم المجلد')),
                  );
                  return;
                }
                // For now, just pop with the name. Caller can listen if needed.
                Navigator.of(context).pop(name);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Text('حفظ', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
