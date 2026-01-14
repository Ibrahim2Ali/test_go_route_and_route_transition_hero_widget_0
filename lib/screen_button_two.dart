import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenButtonTwo extends StatelessWidget {
  const ScreenButtonTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueGrey),
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Padding(
          padding: EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Two',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: Text('سجل الدخول 2'),
              ),
              SizedBox(height: 200),
              Hero(tag: '1', child: Image.asset("assets/app_logo.png")),
            ],
          ),
        ),
      ),
    );
  }
}
