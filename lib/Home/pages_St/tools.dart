import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eduction/core/ui/config/AppColor.dart';
import 'package:flutter_riverpod/legacy.dart';

// Helper: decide whether white foreground is better on a background color
bool useWhiteForeground(Color backgroundColor) {
  return backgroundColor.computeLuminance() < 0.5;
}

// Simple StateProvider to manage the random colors used for "بطاقاتي"
final cardsColorsProvider = StateProvider<List<Color>>(
  (ref) => [Color(0xFFF2C94C), Color(0xFF56CCF2), Color(0xFFB6E388)],
);

// Provider for selected category: 0 = بطاقاتي, 1 = ريلز
final selectedCategoryProvider = StateProvider<int>((ref) => 0);

class ToolsStPage extends ConsumerWidget {
  const ToolsStPage({Key? key}) : super(key: key);

  Widget _actionCard(
    BuildContext context, {
    required bool selected,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    final brightness = Theme.of(context).brightness;
    final defaultTextColor =
        Theme.of(context).textTheme.bodyMedium?.color ?? Colors.black;
    final textColor = selected
        ? Colors.white
        : (brightness == Brightness.dark ? Colors.white70 : defaultTextColor);
    final bg = selected ? AppColor.primary : Theme.of(context).cardColor;
    final borderColor = selected
        ? AppColor.primary.withOpacity(0.2)
        : Colors.grey.shade300;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        height: 48,
        padding: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColor.primary.withOpacity(0.15),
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
        child: Center(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCategoryProvider);
    final cardsColors = ref.watch(cardsColorsProvider);
    final isCards = selected == 0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'محتواي',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onBackground,
            fontSize: 22,
            fontFamily: 'Droid Arabic Kufi',
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.grey[800]
                : Color(0xffF0F4FF),
          ),
          child: IconButton(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: Icon(Icons.arrow_back, color: AppColor.primary),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // action selection row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                reverse: true,
                child: Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    SizedBox(width: 6),
                    _actionCard(
                      context,
                      selected: selected == 0,
                      label: 'بطاقاتي',
                      color: AppColor.primary,
                      onTap: () =>
                          ref.read(selectedCategoryProvider.notifier).state = 0,
                    ),
                    SizedBox(width: 8),
                    _actionCard(
                      context,
                      selected: selected == 1,
                      label: 'ريلز',
                      color: Colors.pink,
                      onTap: () =>
                          ref.read(selectedCategoryProvider.notifier).state = 1,
                    ),
                    SizedBox(width: 6),
                  ],
                ),
              ),

              SizedBox(height: 12),

              // dynamic display
              AnimatedSwitcher(
                duration: Duration(milliseconds: 250),
                child: isCards
                    ? _buildCardsContent(context, ref, cardsColors)
                    : _buildReelsContent(context),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: isCards
          ? FloatingActionButton(
              backgroundColor: AppColor.primary,
              onPressed: () => ref.read(cardsColorsProvider.notifier).state =
                  List.generate(4, (_) {
                    final rng = Random();
                    return Color.fromARGB(
                      255,
                      rng.nextInt(200) + 30,
                      rng.nextInt(200) + 30,
                      rng.nextInt(200) + 30,
                    );
                  }),
              child: Icon(Icons.refresh, color: Colors.white),
            )
          : null,
    );
  }

  Widget _buildCardsContent(
    BuildContext context,
    WidgetRef ref,
    List<Color> cardsColors,
  ) {
    return Container(
      key: ValueKey('cards'),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(3, (i) {
              final color = i < cardsColors.length
                  ? cardsColors[i]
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
                            : Theme.of(context).textTheme.bodyMedium?.color,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        fontFamily: 'Droid Arabic Kufi',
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
                onPressed: () => ref.read(cardsColorsProvider.notifier).state =
                    List.generate(4, (_) {
                      final rng = Random();
                      return Color.fromARGB(
                        255,
                        rng.nextInt(200) + 30,
                        rng.nextInt(200) + 30,
                        rng.nextInt(200) + 30,
                      );
                    }),
                child: Text(
                  'ألبوم بطاقات',
                  style: TextStyle(
                    fontSize: 18,
                    fontFamily: 'Droid Arabic Kufi',
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            childAspectRatio: 1.2,
            children: List.generate(4, (i) {
              final color = i < cardsColors.length
                  ? cardsColors[i]
                  : Colors.grey[200]!;
              return _cardGridTile(
                context,
                color: color,
                index: i,
                count: [3, 5, 2, 4][i],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _cardGridTile(
    BuildContext context, {
    required Color color,
    required int index,
    required int count,
  }) {
    final accent = Color(0xffFFB400);
    final textColor = useWhiteForeground(color)
        ? Colors.white
        : Theme.of(context).textTheme.bodyMedium?.color;
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 8,
            right: 8,
            child: Icon(Icons.folder, color: accent),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: IconButton(
              padding: EdgeInsets.all(6),
              constraints: BoxConstraints(minWidth: 32, minHeight: 32),
              icon: Icon(Icons.arrow_back, size: 18, color: accent),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Back pressed on tile ${index + 1}')),
                );
              },
            ),
          ),
          Center(
            child: Text(
              'بطاقة ${index + 1}',
              style: TextStyle(color: textColor, fontWeight: FontWeight.bold,fontFamily: 'Droid Arabic Kufi',),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                count.toString(),
                style: TextStyle(color: accent, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReelsContent(BuildContext context) {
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

    // compute tile size so image height can be responsive and avoid overflow
    final double totalHorizontalPadding =
        16.0 + 12.0; // outer padding + grid spacing approx
    final double tileWidth =
        (MediaQuery.of(context).size.width - totalHorizontalPadding) / 2;
    final double imageHeight = (tileWidth * 0.55).clamp(80.0, 140.0);

    return Container(
      key: ValueKey('reels'),
      padding: const EdgeInsets.all(12),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        childAspectRatio: 0.7,
        children: List.generate(images.length, (i) {
          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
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
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.asset(
                    images[i % images.length],
                    height: imageHeight,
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
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                          fontFamily: 'Droid Arabic Kufi',
                        ),
                      ),
                      SizedBox(height: 8),
                      Row(
                        textDirection: TextDirection.rtl,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.comment,
                                size: 16,
                                color: Colors.grey[600],
                              ),
                              SizedBox(width: 6),
                              Text(
                                '12',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontFamily: 'Droid Arabic Kufi',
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
                                color: Colors.grey[600],
                              ),
                              SizedBox(width: 6),
                              Text(
                                '345',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontFamily: 'Droid Arabic Kufi',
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
                              color: AppColor.primary,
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
      ),
    );
  }
}
