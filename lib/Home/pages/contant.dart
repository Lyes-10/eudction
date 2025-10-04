import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
class Contant extends ConsumerStatefulWidget {
  const Contant({Key? key}) : super(key: key);

  @override
  ConsumerState<Contant> createState() => _ContantState();
}

class _ContantState extends ConsumerState<Contant> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        title: Text('المحتوى'),
        centerTitle: true,
        backgroundColor: Color(0xFF2867EC),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              // Handle notification icon press
            },
          ),
        ],
      ),
      body: Center(
        child: Text('صفحة المحتوى', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}