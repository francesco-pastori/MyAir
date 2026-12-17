<p align="center">
  <img src="assets/images/app_launcher_icon.png" width="100" alt="MyAir cloud logo">
</p>

<h1 align="center">MyAir</h1>
<p align="center"><strong>Explore air quality on a map and keep a diary of the places you visit.</strong></p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&amp;logo=flutter&amp;logoColor=white">
  <img alt="Dart" src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&amp;logo=dart&amp;logoColor=white">
  <img alt="Firebase" src="https://img.shields.io/badge/Firebase-DD2C00?style=flat-square&amp;logo=firebase&amp;logoColor=white">
  <img alt="Google Maps" src="https://img.shields.io/badge/Google_Maps-18794E?style=flat-square&amp;logo=googlemaps&amp;logoColor=white">
  <img alt="OpenAI API" src="https://img.shields.io/badge/OpenAI_API-202B38?style=flat-square">
</p>

<p align="center">
  <a href="docs/MyAir_Design_Document.pdf"><strong>Design document and full-size screenshots</strong></a> ·
  <a href="#architecture">Architecture</a> ·
  <a href="#testing">Testing</a>
</p>

MyAir is a Flutter app for Android phones and tablets. Tap a point on the map to check current air quality, or select a city and a past date to look up conditions during a visit. Save the result to your diary and the dashboard updates with a new point on your AQI chart.

<p align="center">
  <a href="docs/MyAir_Design_Document.pdf"><img src="docs/screenshots/map.jpg" width="200" alt="Air quality heatmap over Milan with an AQI reading of 63"></a>
  &nbsp;&nbsp;
  <a href="docs/MyAir_Design_Document.pdf"><img src="docs/screenshots/diary.jpg" width="200" alt="Calendar showing a saved visit to London"></a>
  &nbsp;&nbsp;
  <a href="docs/MyAir_Design_Document.pdf"><img src="docs/screenshots/news.jpg" width="200" alt="News feed with global and local tabs"></a>
</p>

<p align="center"><sub>Pollution map · Personal diary · News feed &nbsp; | &nbsp; Original phone and tablet screens on PDF pages 13–32</sub></p>

## From a location to a diary entry

1. **Explore the map.** A custom [tile provider](lib/flutter_flow/flutter_flow_google_map.dart) requests Google Air Quality heatmap tiles for the current zoom level and map coordinates. Tapping the map triggers a separate request for conditions at that point.
2. **Look up a visit.** The [diary](lib/pages/diary/diary_widget.dart) resolves a city through Google Places and requests historical air quality for a timestamp on the selected date. The user reviews the result before saving it.
3. **Track changes.** The [dashboard](lib/pages/home_page/home_page_widget.dart) listens to Firestore updates, plots the Air Quality Index (AQI) over time and calculates averages for AQI and six pollutants — PM₂.₅, PM₁₀, O₃, NO₂, SO₂ and CO.

Each entry represents a point in time. The dashboard gives each saved reading equal weight, so its averages describe the diary entries and cannot estimate a person's cumulative exposure.

## Other features

- **Saved cities** show current conditions for favourite locations alongside the historical dashboard.
- **Pollution news** uses Event Registry to retrieve articles in English, Italian, French or German.
- **Air quality chat** sends the conversation history to OpenAI's Chat Completions API. The original implementation used GPT-3.5 Turbo for general questions about pollution.
- **Local reminders** prompt users to log a visit in the evening. Notification preferences persist on the device.

## Architecture

The team designed the interface in FlutterFlow and extended the Flutter project with Dart code. The client handles navigation, API requests and calculations. Firebase manages identity, shared storage and account cleanup.

```mermaid
flowchart TD
    UI["Flutter screens"] -->|"Place search and base map"| Maps["Google Places and Maps"]
    UI -->|"Heatmap tiles"| AQ["Google Air Quality API"]
    UI -->|"HTTP requests"| API["Dart API manager"]
    API -->|"Current and historical readings"| AQ
    API --> News["Event Registry"]
    API --> Chat["OpenAI"]
    UI -->|"Sign-in"| Auth["Firebase Authentication"]
    UI <-->|"Diary and saved cities"| DB["Cloud Firestore"]
    Auth -->|"Account deleted"| Fn["Cloud Function"]
    Fn -->|"Delete related records"| DB
```

| Component | Implementation |
| --- | --- |
| [State and navigation](lib/main.dart) | Provider and ChangeNotifier share application state. GoRouter manages routes and SharedPreferences stores local settings. |
| [API integration](lib/backend/api_requests/api_calls.dart) | Dart request classes build HTTP requests and extract values from JSON responses. Widgets use FutureBuilder to display results. |
| [Data model](lib/backend/schema/) | Firestore stores profiles in `users`, favourites in `userCities` and readings in `userAQI`. Document references link each saved record to a user. |
| [Account lifecycle](firebase/functions/index.js) | Firebase Authentication supports email and Google sign-in. A JavaScript Cloud Function handles deletion of the profile, saved cities and diary records when an account is removed. |

## Testing

The [integration tests](integration_test/) exercised user flows on Android phones and tablets. The [original test report](docs/MyAir_Design_Document.pdf) (section 6.4) recorded **96% coverage for the diary** and **93% for the pollution map**. Coverage ranged from **69% to 96%** across the screens measured.

Separate [widget tests](test/widget_test/) used fixed data to check how individual components displayed charts, map details and saved cities.

## Academic project

**Francesco Pastori** and **Ismaele Villa** developed MyAir for *Design and Implementation of Mobile Applications* at **Politecnico di Milano**, academic year 2023–2024.

The [design document](docs/MyAir_Design_Document.pdf) includes the data model, light and dark themes, tablet layouts, navigation flow and the original testing report.

> This repository preserves the coursework for review. Credentials and private service configurations have been removed. The included Firestore rules deny all client access.
