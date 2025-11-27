import 'package:chat_app/model/test.dart';
import 'package:chat_app/model/weather_model.dart';
import 'package:chat_app/wather/weather_service.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class WatherPage extends StatefulWidget {
  const WatherPage({super.key});

  @override
  State<WatherPage> createState() => _WatherPageState();
}

class _WatherPageState extends State<WatherPage> {
  final _weatherService = WeatherService("31c0960de6a6fe7200cbd9297c4bb6a0");
  Weather? _weather;

  Person person = Person(name: "Taiful", age: 25);


  _fetchWeather() async{
    String cityName = await _weatherService.getCurrentCity();

    try{
      var weather = await _weatherService.getWeather(cityName);
      setState(() {
        person = person.replaceObject( mAge: 40);
        print(person.name);
        _weather = weather;
      });
    }catch(e){
      print(e);
    }
  }

  String getWeatherAnimation(String? mainCondition){
    if(mainCondition == null) return 'assets/sunny.json';

    switch(mainCondition.toLowerCase()){
      case 'clouds':
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
        return 'assets/windy.json';
      case 'rain':
      case 'drizzle':
      case 'shower rain':
        return 'assets/shower.json';
      case 'thunderstorm':
        return 'assets/storm.json';
      case 'clear':
        return 'assets/sunny.json';

      default: return 'assets/sunny.json';
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
                onTap: () => _fetchWeather(),
                child: Text(_weather?.cityName ?? "loading city..")),

            Lottie.asset(getWeatherAnimation(_weather?.mainCondition)),

            Text('${_weather?.temperature}c'),

            Text(_weather?.mainCondition ?? ""),
            Text('name: '+ person.name),
            Text('age: '+ person.age.toString()),
          ],
        ),
      ),
    );
  }
}
