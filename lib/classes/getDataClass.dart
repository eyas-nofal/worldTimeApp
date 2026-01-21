import 'dart:convert';
import 'package:http/http.dart';
import 'package:intl/intl.dart';

class AllCountries {
  late bool isMorning;       // True if it's daytime used for background image logic
  late String timeNowInString; // Formatted time string to be displayed
  late String timeLocation;   // Location name received from the API

  final String flag;          // Asset path for the country flag image
  final String countryName;   // Readable name of the country
  final String link;          // API endpoint suffix (e.g., 'Asia/Amman')

  AllCountries({
    required this.flag,
    required this.countryName,
    required this.link,
  });

  // Fetches real-time data from the World Time API
  Future<void> getTime() async {
    try {
      // Perform the GET request
      Response response = await get(

        Uri.parse("https://time.now/developer/api/timezone/$link"),

      );

      // Parse JSON string into a Map
      Map data = jsonDecode(response.body);

      // Extract the UTC datetime and the offset
      DateTime now = DateTime.parse(data["utc_datetime"]);
      int offset = int.parse(data["utc_offset"].substring(0, 3));
      
      // Calculate the local time by adding the offset to UTC
      DateTime realTime = now.add(Duration(hours: offset));

      // Format time (e.g., 03:30 PM) and store location
      timeNowInString = DateFormat('hh:mm a').format(realTime);
      timeLocation = data["timezone"];
      
      // Determine if it is day or night based on the hour (6 AM to 6 PM)
      isMorning = realTime.hour >= 6 && realTime.hour < 18;
    } catch (e) {
      // Fallback values in case of API or Network failure
      timeNowInString = "Error";
      timeLocation = "Unknown";
      isMorning = true;
    }
  }
}