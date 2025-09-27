import 'package:covid_19_new/modle/World_states_model.dart';
import 'package:covid_19_new/serives/states_serives.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'countries.dart';

class world_state extends StatefulWidget {
  const world_state({super.key});

  @override
  State<world_state> createState() => _world_stateState();
}

class _world_stateState extends State<world_state>
    with TickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: Duration(seconds: 3),
    vsync: this,
  )..repeat();

  final colorList = <Color>[
    Color(0xff4285F4),
    Color(0xff1aa260),
    Color(0xffde5246),
    Color(0xffde7831),
  ];

  @override
  Widget build(BuildContext context) {
    StatesSeveris statesSeveris = StatesSeveris();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: MediaQuery.of(context).size.height * .01),
              FutureBuilder(
                future: statesSeveris.fecthWorldStatesRecord(),
                builder: (context, AsyncSnapshot<WorldStatesModel> Snapshot) {
                  if (Snapshot.hasData) {
                    return Column(
                      children: [
                        PieChart(
                          dataMap: {
                            'TOTAL': double.parse(Snapshot.data!.cases!.toString(),
                            ),
                            'RECOVERED': double.parse(Snapshot.data!.recovered!.toString(),
                            ),
                            'DEATH': double.parse(Snapshot.data!.deaths!.toString(),
                            ),
                            'Active': double.parse(Snapshot.data!.active!.toString(),
                            ),
                          },
                          colorList: colorList,
                          chartRadius: MediaQuery.of(context).size.width / 2.5,
                          legendOptions: LegendOptions(
                            legendPosition: LegendPosition.left,
                          ),
                          chartValuesOptions: ChartValuesOptions(
                            showChartValuesInPercentage: true,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: MediaQuery.of(context).size.height * .06,
                          ),
                          child: Card(
                            child: Column(
                              children: [
                                ReusebleRow(
                                  tiltle: 'TOTAL',
                                  value: Snapshot.data!.cases!.toString(),
                                ),
                                ReusebleRow(
                                  tiltle: 'RECOVERED',
                                  value: Snapshot.data!.recovered!.toString(),
                                ),
                                ReusebleRow(
                                  tiltle: 'DEATHS',
                                  value: Snapshot.data!.deaths!.toString(),
                                ),
                                ReusebleRow(
                                  tiltle: 'ACTIVE',
                                  value: Snapshot.data!.active!.toString(),
                                ),
                              ],
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => countries()));
                          },
                          child: Container(
                            height: MediaQuery.of(context).size.height * .05,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.blue,
                            ),
                            child: Center(child: Text('Track country')),
                          ),
                        ),
                      ],
                    );
                  } else if (Snapshot.connectionState ==
                      ConnectionState.waiting) {
                    return Expanded(
                      child: Center(
                        child: SpinKitFadingCircle(
                          color: Colors.black,
                          size: 60,
                          controller: _controller,
                        ),
                      ),
                    );
                  } else {
                    return Text("Something went wrong");
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}





class ReusebleRow extends StatelessWidget {
  String tiltle, value;
  ReusebleRow({Key? key, required this.tiltle, required this.value})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20, right: 30, top: 20, bottom: 20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text(tiltle), Text(value)],
          ),
          SizedBox(height: 10),
          Divider(),
        ],
      ),
    );
  }
}
