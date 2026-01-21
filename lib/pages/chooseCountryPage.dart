import 'package:flutter/material.dart';
import 'package:worldtimeapp/classes/getDataClass.dart';

class ChooseCountryPage extends StatefulWidget {
  const ChooseCountryPage({super.key});

  @override
  State<ChooseCountryPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ChooseCountryPage> {
  // A hardcoded list of AllCountries objects to populate the selection UI
  List<AllCountries> allCountriesList = [
    AllCountries(
      flag: "jordan.png",
      countryName: "Amman - Jordan",
      link: 'Asia/Amman',
    ),
    AllCountries(
      flag: "egypt.png",
      countryName: "Cairo - Egypt",
      link: 'Africa/Cairo',
    ),
    AllCountries(
      flag: "sa.png",
      countryName: "Riyadh - Saudi Arabia",
      link: 'Asia/Riyadh',
    ),
    AllCountries(
      flag: "algeria.png",
      countryName: "Algiers - Algeria",
      link: 'Africa/Algiers',
    ),
    AllCountries(
      flag: "tunisia.png",
      countryName: "Tunis - Tunisia",
      link: 'Africa/Tunis',
    ),
    AllCountries(
      flag: "canada.png",
      countryName: "Ottawa - Canada",
      link: 'America/Toronto',
    ),
    AllCountries(
      flag: "australia.png",
      countryName: "Sydney - Australia",
      link: 'Australia/Sydney',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("Choose Location"),
        backgroundColor: Colors.grey,
        elevation: 2,
        shadowColor: Colors.grey,
      ),
      backgroundColor: const Color.fromARGB(255, 199, 198, 198),
      body: ListView.builder(
        itemCount: allCountriesList.length, // Total number of items in our list
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 5.0,
            ),
            child: Card(
              child: ListTile(
                onTap: () async {
                  AllCountries choosenCountry = allCountriesList[index];

                  await choosenCountry.getTime(); 
                  
                  if (!mounted) return;

                  Navigator.pop(context, {
                    "timeHoursMinutes": choosenCountry.timeNowInString,
                    "location": choosenCountry.timeLocation,
                    "isMorning": choosenCountry.isMorning,
                  });
                },
                title: Text(allCountriesList[index].countryName),
                // Display the country flag inside a circular avatar
                leading: CircleAvatar(
                  backgroundImage: AssetImage(
                    "assets/${allCountriesList[index].flag}",
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
