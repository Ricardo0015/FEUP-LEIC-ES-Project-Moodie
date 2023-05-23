import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:moodie/globals.dart' as globals;

class LoadingPage extends StatelessWidget{
  const LoadingPage ({Key ? key}) : super(key: key);

  @override
  Widget build(BuildContext context){
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromRGBO(112, 29, 83, 1),
              Color.fromRGBO(30, 30, 30, 1)
            ]),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: SpinKitWave(
            size: 80,
            itemBuilder: (context, index){
              final colors = [globals.moods[0].getDarkColor(),globals.moods[1].getDarkColor(),globals.moods[2].getDarkColor(),globals.moods[3].getDarkColor(),globals.moods[4].getDarkColor() ];
              final color = colors[index%colors.length];

              return DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(color).withOpacity(0.7),
                  ),
              );
            },
          )
        ),
      ),
    );
  }

}