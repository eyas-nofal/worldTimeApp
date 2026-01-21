import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:worldtimeapp/classes/getDataClass.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  Future<void> getTime() async {
    AllCountries allCountriesClass = AllCountries(flag: "", countryName: "", link: "Asia/Amman");
    await allCountriesClass.getTime();

    if (!mounted) return; 

    Navigator.pushReplacementNamed(
      context,
      '/StartPage',
      arguments: {
        "timeHoursMinutes": allCountriesClass.timeNowInString,
        "location": allCountriesClass.timeLocation,
        "isMorning": allCountriesClass.isMorning,
      },
    );
  }

  @override
  void initState() {
    super.initState();
    getTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SpinKitSpinningLines(
          color: const Color.fromARGB(255, 182, 18, 18),
          size: 150,
        ),
      ),
    );
  }
}