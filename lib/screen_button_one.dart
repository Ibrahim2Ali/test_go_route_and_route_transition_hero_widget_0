import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenButtonOne extends StatelessWidget {
  const ScreenButtonOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber),
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'One',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              OutlinedButton(
                onPressed: () => context.pop(),
                child: Text('سجل الدخول 1'),
              ),
              SizedBox(height: 200),
              Hero(
                 tag: '1',
                child: Image.asset("assets/app_logo.png")),
            ],
          ),
        ),
      ),
    );
  }
}
