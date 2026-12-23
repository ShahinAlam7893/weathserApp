import 'package:flutter/material.dart';
import 'package:garibook_test_app/core/data/current_model.dart';

class CurrentWeatherCard extends StatelessWidget {
  final CurrentModel currentWeather;
  const new({
    super.key, 
    required this.currentWeather,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cloud,color: Colors.white, size: 40,),
              SizedBox(width: 2,),
              Text("${currentWeather.current?.temperature2m?.toDouble()}${currentWeather.currentUnits?.temperature2m}", style: TextStyle(color: Colors.white,fontSize: 40),)
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.air, color: Colors.white,size: 40),
              SizedBox(width: 2,),
              Text("${currentWeather.current?.windSpeed10m.toString()}", style: TextStyle(color: Colors.white, fontSize: 40),)
            ],
          ),
          // Row(
          //   children: [
          //     Text("H: max temp   L: min temp", style: TextStyle(color: Colors.green),)
          //   ],
          // ),
        ],
      ),
    );
  }
}