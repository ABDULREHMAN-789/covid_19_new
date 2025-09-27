import 'package:covid_19_new/world_state.dart';
import 'package:flutter/material.dart';


class DetailScreen extends StatefulWidget {
  String name ;
  String image ;
  int totalCase  , active , todayDeaths,test ;
  DetailScreen({
    required this.image,
    required this.name,
    required this.totalCase,
    required this.todayDeaths,
    required this.active,
    required this.test,


  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.name),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Padding(
                padding:  EdgeInsets.only(top: MediaQuery.of(context).size.height*0.067),
                child: Card(
                  child: Column(
                    children: [
                      SizedBox(height: MediaQuery.of(context).size.height*0.07),
                      ReusebleRow(tiltle: 'case', value: widget.totalCase.toString()),
                      ReusebleRow(tiltle: 'Total Dath', value: widget.todayDeaths.toString()),
                      ReusebleRow(tiltle: 'Active', value: widget.active.toString()),
                      ReusebleRow(tiltle: 'Test', value: widget.test.toString()),


                    ],
                  ),
                ),
              ),
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(widget.image),

              )
            ],
          )
        ],
      ),
    );
  }
}
