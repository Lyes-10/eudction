import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Carts extends ConsumerStatefulWidget {
  const Carts({Key? key}) : super(key: key);

  @override
  ConsumerState<Carts> createState() => _CartsState();
}

class _CartsState extends ConsumerState<Carts> {
  final Random _rng = Random();
  List<Color> _cardsColors = [Colors.white, Colors.white, Colors.white];

  @override
  void initState() {
    super.initState();
    _generateCardsColors();
  }

  void _generateCardsColors() {
    setState(() {
      _cardsColors = List.generate(3, (_) {
        return Color.fromARGB(
          255,
          _rng.nextInt(200) + 30,
          _rng.nextInt(200) + 30,
          _rng.nextInt(200) + 30,
        );
      });
    });
  }

  Widget _cardGridTile({
    required Color color,
    required int count,
    required int index,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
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
            child: Icon(Icons.folder, color: Color(0xffFFB400)),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: IconButton(
                padding: EdgeInsets.all(6),
                constraints: BoxConstraints(minWidth: 32, minHeight: 32),
                icon: Icon(Icons.arrow_back, color: Color(0xffFFB400)),
                onPressed: () {},
              ),
            ),
          ),
          Center(
            child: Text(
              'بطاقة ${index + 1}',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                '$count',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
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
          'بطاقاتي',
          style: TextStyle(color: Colors.black, fontSize: 20),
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // three colored tiles row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(3, (i) {
                  final color = _cardsColors[i];
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 6),
                      padding: EdgeInsets.all(12),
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
                      height: 104,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(width: 8),
                              Icon(Icons.folder, color: Colors.white),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'عنوان',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                '6',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 12),
              // small row aligned to end (similar to content)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _generateCardsColors,
                    child: Text('تحديث الألوان'),
                  ),
                ],
              ),
              SizedBox(height: 12),
              // 2x2 grid
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                children: List.generate(4, (i) {
                  final color = Colors.white;
                  final count = 6;
                  return _cardGridTile(color: color, count: count, index: i);
                }),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // placeholder action: show dialog to create new folder
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('إنشاء بطاقة جديدة'),
              content: Text('هذه دالة مكانية لإنشاء بطاقة جديدة.'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('إغلاق'),
                ),
              ],
            ),
          );
        },
        backgroundColor: Color(0xFF2967ED),
        child: Icon(Icons.add),
      ),
    );
  }
}
