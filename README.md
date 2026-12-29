# Flutter World Time App

A Flutter world clock that fetches live timezone data over HTTP and adapts its background image to daytime or nighttime in the selected city.

**Flutter · Dart · REST API (`http`) · `intl`**

---

## Features

- **Live Timezone Fetching:** Queries `https://time.now/developer/api/timezone/<zone>` via `http` and parses `utc_datetime` and `utc_offset` into `hh:mm a` format using `intl`.
- **Day/Night Theme Switching:** Automatically displays `assets/day.png` between 06:00 and 17:59 local time and `assets/night.png` otherwise.
- **City Selection with Flags:** Includes 7 cities with bundled flag icons — Amman, Cairo, Riyadh, Algiers, Tunis, Ottawa (`America/Toronto`), and Sydney — defaulting to `Asia/Amman` on startup.
- **Loading & Feedback:** Shows a `SpinKitSpinningLines` loader (`flutter_spinkit`) while fetching the initial timezone and uses `fluttertoast` if the user returns from the city list without choosing a city.

## Implementation & Offline Behavior

Navigation uses Flutter named routes (`/LoadingPage`, `/StartPage`, `/ChooseCountryPage`), passing timezone maps back via `Navigator.pop`. Network access is required to fetch current times; if the API request fails or the device is offline, `AllCountries.getTime()` catches the error and falls back to `"Error"` and `"Unknown"` without offline timezone calculation.

---

## Prerequisites & Setup

### Prerequisites
- **Flutter SDK** and **Dart SDK** `^3.10.7`
- Internet access for remote timezone API requests

### Run Locally
```bash
git clone https://github.com/eyas-nofal/worldTimeApp.git
cd worldTimeApp
flutter pub get
flutter run
```
