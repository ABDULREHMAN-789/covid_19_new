
import 'dart:async';
import 'package:covid_19_new/world_state.dart';
import 'package:flutter/material.dart';
import 'dart:math'as math;

class splish extends StatefulWidget {
  const splish({super.key});

  @override
  State<splish> createState() => _splishState();
}

class _splishState extends State<splish> with TickerProviderStateMixin {

  late final AnimationController _controller = AnimationController(
    duration: Duration(seconds: 7),
      vsync: this).. repeat();



  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Timer(Duration(seconds:3), () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => world_state()), // ya World() agar class ka naam yeh hai
        );
      });
    });
  }









  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
              animation: _controller,
              child: Container(
                height: 400,
                width: 400,
                child: Image(image:AssetImage('assets/image/viru.png')),
              ),
              builder: (BuildContext context, Widget? child){
                return Transform.rotate(
                  angle:  _controller.value* 2.0* math.pi,
                  child:   child,

                );
              }),
          SizedBox(height: MediaQuery.of(context).size.height*.2,),
          Align(
            alignment: Alignment.center,
            child: Center(
              child: Text('  Covid-19\nTracker app' ,style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold
              ),),
            ),
          )

        ],
      ),
    );
  }
}
