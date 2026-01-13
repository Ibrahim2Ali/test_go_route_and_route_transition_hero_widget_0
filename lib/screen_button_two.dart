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
          padding: const EdgeInsets.all(40.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Two',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () => context.pop(),
                  child: Text('سجل الدخول 2'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
