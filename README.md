World Time Application 
A functional and stylish Flutter application that provides real-time clock data for various cities across the globe. The app demonstrates the use of REST APIs, asynchronous programming, and dynamic UI updates based on real-time data.

Features
Live Time Data: Integrates with the World Time API to fetch accurate, real-time data.

Dynamic Theme Switching: The application automatically detects if it is day or night in the selected city and updates the background image accordingly.

Named Routing: Implements a clean navigation structure for moving between screens.

Interactive Selection: A dedicated page for choosing different countries with flag icons and organized lists.

User Experience: Includes a professional loading spinner and toast notifications for a polished feel.

🛠️ Tech Stack & Packages
Framework: Flutter

Networking: http - For making GET requests to the time server.

Date Formatting: intl - To convert raw UTC data into a readable hh:mm a format.

UI Components: * flutter_spinkit: For the "Spinning Lines" loading animation.

fluttertoast: To provide feedback when a user navigates back without selection.

Application Flow
Loading Screen: The entry point where the app fetches default timezone data (Amman, Jordan).

Home Dashboard: Displays the current time, location name, and a background representing the time of day.

Selection Screen: A list of various global cities. When a user selects a city, the app fetches new data and pops back to the dashboard to update the view.