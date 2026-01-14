import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_go_route_and_route_transition_hero_widget_0/router/named_router.dart';

class ButtonBaker extends StatelessWidget {
  const ButtonBaker({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.black),
      body: Padding(
        padding: EdgeInsets.all(40),
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width,
          height: MediaQuery.sizeOf(context).height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 15,
            children: [
              Hero(
                tag: '1',
                child: Image.asset("assets/app_logo.png")),
              Spacer(),
              FilledButton(
                onPressed: () => context.push(NamedRouter.screenButtonOne),
                child: Text('one'),
              ),
              FilledButton(
                onPressed: () => context.push(NamedRouter.screenButtonTwo),
                child: Text('Two'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
