import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<StartPage> {
  Map receivedData = {}; // Stores the time data passed from other routes

  @override
  Widget build(BuildContext context) {
    // Collect data from the Navigator arguments if the map is empty
    if (receivedData.isEmpty) {
      receivedData = ModalRoute.of(context)!.settings.arguments as Map;
    }

    // Select background image based on day/night status
    String imgDependingOnTime = receivedData["isMorning"] ? "day.png" : "night.png";

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/$imgDependingOnTime"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(

                  backgroundColor: const Color.fromARGB(61, 33, 149, 243),

                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(

                    borderRadius: BorderRadius.circular(12),

                  ),

                ),
                onPressed: () async {
                  // Wait for the user to pick a new location from the ChooseCountryPage
                  dynamic result = await Navigator.pushNamed(context, '/ChooseCountryPage');

                  if (result == null) {
                    // Notify user if they backed out without selecting a country
                    Fluttertoast.showToast(msg: "You haven't chosen a country");
                  } else {
                    // Update the UI with the newly selected country's time
                    setState(() {
                      receivedData = result;
                    });
                  }
                },
                icon: const Icon(Icons.location_pin),
                label: const Text("Choose Country", style: TextStyle(fontSize: 25)),
              ),
              const SizedBox(height: 400),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                color: const Color.fromARGB(69, 0, 0, 0),
                width: double.infinity,
                child: Column(
                  children: [
                    Text(receivedData["timeHoursMinutes"], style: const TextStyle(fontSize: 50, color: Colors.white)),
                    const SizedBox(height: 30),
                    Text(receivedData["location"], style: const TextStyle(fontSize: 30, color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}