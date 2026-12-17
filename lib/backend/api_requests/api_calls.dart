import 'dart:convert';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start OpenAI ChatGPT Group Code

class OpenAIChatGPTGroup {
  static String baseUrl = 'https://api.openai.com/v1';
  static Map<String, String> headers = {
    'Content-Type': 'application/json',
  };
  static SendFullPromptCall sendFullPromptCall = SendFullPromptCall();
}

class SendFullPromptCall {
  Future<ApiCallResponse> call({
    String? apiKey = 'your_api_key',
    dynamic promptJson,
  }) async {
    final prompt = _serializeJson(promptJson);
    final ffApiRequestBody = '''
{
  "model": "gpt-3.5-turbo-0125",
  "messages": $prompt
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Send Full Prompt',
      apiUrl: '${OpenAIChatGPTGroup.baseUrl}/chat/completions',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: true,
    );
  }

  int? createdTimestamp(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.created''',
      ));
  String? role(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.choices[:].message.role''',
      ));
  String? content(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.choices[:].message.content''',
      ));
}

/// End OpenAI ChatGPT Group Code

class GetNewsPollutionCall {
  static Future<ApiCallResponse> call({
    String? language = 'eng',
  }) async {
    final ffApiRequestBody = '''
{
  "action": "getArticles",
  "keyword": "Pollution",
  "articlesPage": 1,
  "articlesCount": 10,
  "articlesSortBy": "date",
  "articlesSortByAsc": false,
  "articlesArticleBodyLen": -1,
  "resultType": "articles",
  "apiKey": "your_api_key",
  "forceMaxDataTimeWindow": 31,
  "isDuplicateFilter": "skipDuplicates",
  "lang": "$language"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'getNewsPollution',
      apiUrl: 'http://eventregistry.org/api/v1/article/getArticles',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }

  static List? results(dynamic response) => getJsonField(
        response,
        r'''$.articles.results''',
        true,
      ) as List?;
  static dynamic articles(dynamic response) => getJsonField(
        response,
        r'''$.articles''',
      );
  static List<String>? title(dynamic response) => (getJsonField(
        response,
        r'''$.articles.results[:].title''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? image(dynamic response) => (getJsonField(
        response,
        r'''$.articles.results[:].image''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class AirQualityByHourCall {
  static Future<ApiCallResponse> call({
    double? lat = 45,
    double? lon = 11,
    String? date = '2024-04-04T15:01:23Z',
  }) async {
    final ffApiRequestBody = '''
{
  "dateTime": "$date",
  "location": {
    "latitude": $lat,
    "longitude": $lon
  },
  "universalAqi": false,
  "extraComputations": [
    "HEALTH_RECOMMENDATIONS",
    "DOMINANT_POLLUTANT_CONCENTRATION",
    "POLLUTANT_CONCENTRATION",
    "POLLUTANT_ADDITIONAL_INFO",
    "LOCAL_AQI"
  ],
  "languageCode": "en",
  "customLocalAqis":
  [
  {"regionCode": "al", "aqi": "usa_epa"},
  {"regionCode": "as", "aqi": "usa_epa"},
  {"regionCode": "ad", "aqi": "usa_epa"},
  {"regionCode": "ar", "aqi": "usa_epa"},
  {"regionCode": "am", "aqi": "usa_epa"},
  {"regionCode": "au", "aqi": "usa_epa"},
  {"regionCode": "at", "aqi": "usa_epa"},
  {"regionCode": "az", "aqi": "usa_epa"},
  {"regionCode": "bs", "aqi": "usa_epa"},
  {"regionCode": "bh", "aqi": "usa_epa"},
  {"regionCode": "bd", "aqi": "usa_epa"},
  {"regionCode": "by", "aqi": "usa_epa"},
  {"regionCode": "be", "aqi": "usa_epa"},
  {"regionCode": "ba", "aqi": "usa_epa"},
  {"regionCode": "br", "aqi": "usa_epa"},
  {"regionCode": "bn", "aqi": "usa_epa"},
  {"regionCode": "bg", "aqi": "usa_epa"},
  {"regionCode": "ca", "aqi": "usa_epa"},
  {"regionCode": "cl", "aqi": "usa_epa"},
  {"regionCode": "cn", "aqi": "usa_epa"},
  {"regionCode": "co", "aqi": "usa_epa"},
  {"regionCode": "cr", "aqi": "usa_epa"},
  {"regionCode": "hr", "aqi": "usa_epa"},
  {"regionCode": "cy", "aqi": "usa_epa"},
  {"regionCode": "cz", "aqi": "usa_epa"},
  {"regionCode": "dk", "aqi": "usa_epa"},
  {"regionCode": "ec", "aqi": "usa_epa"},
  {"regionCode": "eg", "aqi": "usa_epa"},
  {"regionCode": "ee", "aqi": "usa_epa"},
  {"regionCode": "et", "aqi": "usa_epa"},
  {"regionCode": "fi", "aqi": "usa_epa"},
  {"regionCode": "fr", "aqi": "usa_epa"},
  {"regionCode": "ge", "aqi": "usa_epa"},
  {"regionCode": "de", "aqi": "usa_epa"},
  {"regionCode": "gi", "aqi": "usa_epa"},
  {"regionCode": "gr", "aqi": "usa_epa"},
  {"regionCode": "gu", "aqi": "usa_epa"},
  {"regionCode": "gg", "aqi": "usa_epa"},
  {"regionCode": "hk", "aqi": "usa_epa"},
  {"regionCode": "hu", "aqi": "usa_epa"},
  {"regionCode": "in", "aqi": "usa_epa"},
  {"regionCode": "id", "aqi": "usa_epa"},
  {"regionCode": "ie", "aqi": "usa_epa"},
  {"regionCode": "il", "aqi": "usa_epa"},
  {"regionCode": "it", "aqi": "usa_epa"},
  {"regionCode": "jp", "aqi": "usa_epa"},
  {"regionCode": "je", "aqi": "usa_epa"},
  {"regionCode": "jo", "aqi": "usa_epa"},
  {"regionCode": "ke", "aqi": "usa_epa"},
  {"regionCode": "kr", "aqi": "usa_epa"},
  {"regionCode": "kw", "aqi": "usa_epa"},
  {"regionCode": "lv", "aqi": "usa_epa"},
  {"regionCode": "li", "aqi": "usa_epa"},
  {"regionCode": "lt", "aqi": "usa_epa"},
  {"regionCode": "lu", "aqi": "usa_epa"},
  {"regionCode": "my", "aqi": "usa_epa"},
  {"regionCode": "mt", "aqi": "usa_epa"},
  {"regionCode": "mu", "aqi": "usa_epa"},
  {"regionCode": "mx", "aqi": "usa_epa"},
  {"regionCode": "md", "aqi": "usa_epa"},
  {"regionCode": "mn", "aqi": "usa_epa"},
  {"regionCode": "me", "aqi": "usa_epa"},
  {"regionCode": "ma", "aqi": "usa_epa"},
  {"regionCode": "np", "aqi": "usa_epa"},
  {"regionCode": "nl", "aqi": "usa_epa"},
  {"regionCode": "nz", "aqi": "usa_epa"},
  {"regionCode": "mk", "aqi": "usa_epa"},
  {"regionCode": "no", "aqi": "usa_epa"},
  {"regionCode": "pk", "aqi": "usa_epa"},
  {"regionCode": "pe", "aqi": "usa_epa"},
  {"regionCode": "ph", "aqi": "usa_epa"},
  {"regionCode": "pl", "aqi": "usa_epa"},
  {"regionCode": "pt", "aqi": "usa_epa"},
  {"regionCode": "pr", "aqi": "usa_epa"},
  {"regionCode": "qa", "aqi": "usa_epa"},
  {"regionCode": "re", "aqi": "usa_epa"},
  {"regionCode": "ro", "aqi": "usa_epa"},
  {"regionCode": "ru", "aqi": "usa_epa"},
  {"regionCode": "sa", "aqi": "usa_epa"},
  {"regionCode": "rs", "aqi": "usa_epa"},
  {"regionCode": "sg", "aqi": "usa_epa"},
  {"regionCode": "sk", "aqi": "usa_epa"},
  {"regionCode": "si", "aqi": "usa_epa"},
  {"regionCode": "za", "aqi": "usa_epa"},
  {"regionCode": "es", "aqi": "usa_epa"},
  {"regionCode": "lk", "aqi": "usa_epa"},
  {"regionCode": "se", "aqi": "usa_epa"},
  {"regionCode": "ch", "aqi": "usa_epa"},
  {"regionCode": "tw", "aqi": "usa_epa"},
  {"regionCode": "th", "aqi": "usa_epa"},
  {"regionCode": "tr", "aqi": "usa_epa"},
  {"regionCode": "ug", "aqi": "usa_epa"},
  {"regionCode": "ua", "aqi": "usa_epa"},
  {"regionCode": "ae", "aqi": "usa_epa"},
  {"regionCode": "gb", "aqi": "usa_epa"},
  {"regionCode": "us", "aqi": "usa_epa"},
  {"regionCode": "ve", "aqi": "usa_epa"},
  {"regionCode": "vn", "aqi": "usa_epa"},
  {"regionCode": "vi", "aqi": "usa_epa"}
]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AirQualityByHour',
      apiUrl:
          'https://airquality.googleapis.com/v1/history:lookup?key=YOUR_GOOGLE_API_KEY',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
  static int? aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.hoursInfo[:].indexes[:].aqi''',
      ));
  static double? concentrationO3(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.hoursInfo[:].pollutants[0].concentration.value''',
      ));
  static double? concentrationPM10(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.hoursInfo[:].pollutants[1].concentration.value''',
      ));
  static double? concentrationPM25(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.hoursInfo[:].pollutants[2].concentration.value''',
      ));
  static double? concentrationCO(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.hoursInfo[:].pollutants[3].concentration.value''',
      ));
  static double? concentrationSO2(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.hoursInfo[:].pollutants[4].concentration.value''',
      ));
  static double? concentrationNO2(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.hoursInfo[:].pollutants[5].concentration.value''',
      ));
}


/* class AirQualityByCoordinates {
  static Future<ApiCallResponse> call({
    String? city = 'Milan',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'airQualityCurrentCondition',
      apiUrl: 'https://api.api-ninjas.com/v1/airquality?city=$city',
      callType: ApiCallType.GET,
      headers: {
        'X-Api-Key': 'YOUR_API_NINJAS_KEY',
      },
      params: {
        'city': city,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }

  static int? aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.overall_aqi''',
      ));
  static int? pm10aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.PM10.aqi''',
      ));
  static int? so2aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.SO2.aqi''',
      ));
  static int? o3aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.O3.aqi''',
      ));
  static int? no2aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.NO2.aqi''',
      ));
  static int? coaqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.CO.aqi''',
      ));
  static int? pm25aqi(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$["PM2.5"].aqi''',
      ));
} */

class AirQualityByCoordinatesCall {
  static Future<ApiCallResponse> call(
    double? latitude,
    double? longitude,
  ) async {
    final ffApiRequestBody = '''
{
  "universalAqi": false,
  "location": {
    "latitude": $latitude,
    "longitude": $longitude
  },
  "extraComputations": [
    "HEALTH_RECOMMENDATIONS",
    "DOMINANT_POLLUTANT_CONCENTRATION",
    "POLLUTANT_CONCENTRATION",
    "POLLUTANT_ADDITIONAL_INFO",
    "LOCAL_AQI"
  ],
  "languageCode": "en",
  "customLocalAqis": [
  {"regionCode": "al", "aqi": "usa_epa"},
  {"regionCode": "as", "aqi": "usa_epa"},
  {"regionCode": "ad", "aqi": "usa_epa"},
  {"regionCode": "ar", "aqi": "usa_epa"},
  {"regionCode": "am", "aqi": "usa_epa"},
  {"regionCode": "au", "aqi": "usa_epa"},
  {"regionCode": "at", "aqi": "usa_epa"},
  {"regionCode": "az", "aqi": "usa_epa"},
  {"regionCode": "bs", "aqi": "usa_epa"},
  {"regionCode": "bh", "aqi": "usa_epa"},
  {"regionCode": "bd", "aqi": "usa_epa"},
  {"regionCode": "by", "aqi": "usa_epa"},
  {"regionCode": "be", "aqi": "usa_epa"},
  {"regionCode": "ba", "aqi": "usa_epa"},
  {"regionCode": "br", "aqi": "usa_epa"},
  {"regionCode": "bn", "aqi": "usa_epa"},
  {"regionCode": "bg", "aqi": "usa_epa"},
  {"regionCode": "ca", "aqi": "usa_epa"},
  {"regionCode": "cl", "aqi": "usa_epa"},
  {"regionCode": "cn", "aqi": "usa_epa"},
  {"regionCode": "co", "aqi": "usa_epa"},
  {"regionCode": "cr", "aqi": "usa_epa"},
  {"regionCode": "hr", "aqi": "usa_epa"},
  {"regionCode": "cy", "aqi": "usa_epa"},
  {"regionCode": "cz", "aqi": "usa_epa"},
  {"regionCode": "dk", "aqi": "usa_epa"},
  {"regionCode": "ec", "aqi": "usa_epa"},
  {"regionCode": "eg", "aqi": "usa_epa"},
  {"regionCode": "ee", "aqi": "usa_epa"},
  {"regionCode": "et", "aqi": "usa_epa"},
  {"regionCode": "fi", "aqi": "usa_epa"},
  {"regionCode": "fr", "aqi": "usa_epa"},
  {"regionCode": "ge", "aqi": "usa_epa"},
  {"regionCode": "de", "aqi": "usa_epa"},
  {"regionCode": "gi", "aqi": "usa_epa"},
  {"regionCode": "gr", "aqi": "usa_epa"},
  {"regionCode": "gu", "aqi": "usa_epa"},
  {"regionCode": "gg", "aqi": "usa_epa"},
  {"regionCode": "hk", "aqi": "usa_epa"},
  {"regionCode": "hu", "aqi": "usa_epa"},
  {"regionCode": "in", "aqi": "usa_epa"},
  {"regionCode": "id", "aqi": "usa_epa"},
  {"regionCode": "ie", "aqi": "usa_epa"},
  {"regionCode": "il", "aqi": "usa_epa"},
  {"regionCode": "it", "aqi": "usa_epa"},
  {"regionCode": "jp", "aqi": "usa_epa"},
  {"regionCode": "je", "aqi": "usa_epa"},
  {"regionCode": "jo", "aqi": "usa_epa"},
  {"regionCode": "ke", "aqi": "usa_epa"},
  {"regionCode": "kr", "aqi": "usa_epa"},
  {"regionCode": "kw", "aqi": "usa_epa"},
  {"regionCode": "lv", "aqi": "usa_epa"},
  {"regionCode": "li", "aqi": "usa_epa"},
  {"regionCode": "lt", "aqi": "usa_epa"},
  {"regionCode": "lu", "aqi": "usa_epa"},
  {"regionCode": "my", "aqi": "usa_epa"},
  {"regionCode": "mt", "aqi": "usa_epa"},
  {"regionCode": "mu", "aqi": "usa_epa"},
  {"regionCode": "mx", "aqi": "usa_epa"},
  {"regionCode": "md", "aqi": "usa_epa"},
  {"regionCode": "mn", "aqi": "usa_epa"},
  {"regionCode": "me", "aqi": "usa_epa"},
  {"regionCode": "ma", "aqi": "usa_epa"},
  {"regionCode": "np", "aqi": "usa_epa"},
  {"regionCode": "nl", "aqi": "usa_epa"},
  {"regionCode": "nz", "aqi": "usa_epa"},
  {"regionCode": "mk", "aqi": "usa_epa"},
  {"regionCode": "no", "aqi": "usa_epa"},
  {"regionCode": "pk", "aqi": "usa_epa"},
  {"regionCode": "pe", "aqi": "usa_epa"},
  {"regionCode": "ph", "aqi": "usa_epa"},
  {"regionCode": "pl", "aqi": "usa_epa"},
  {"regionCode": "pt", "aqi": "usa_epa"},
  {"regionCode": "pr", "aqi": "usa_epa"},
  {"regionCode": "qa", "aqi": "usa_epa"},
  {"regionCode": "re", "aqi": "usa_epa"},
  {"regionCode": "ro", "aqi": "usa_epa"},
  {"regionCode": "ru", "aqi": "usa_epa"},
  {"regionCode": "sa", "aqi": "usa_epa"},
  {"regionCode": "rs", "aqi": "usa_epa"},
  {"regionCode": "sg", "aqi": "usa_epa"},
  {"regionCode": "sk", "aqi": "usa_epa"},
  {"regionCode": "si", "aqi": "usa_epa"},
  {"regionCode": "za", "aqi": "usa_epa"},
  {"regionCode": "es", "aqi": "usa_epa"},
  {"regionCode": "lk", "aqi": "usa_epa"},
  {"regionCode": "se", "aqi": "usa_epa"},
  {"regionCode": "ch", "aqi": "usa_epa"},
  {"regionCode": "tw", "aqi": "usa_epa"},
  {"regionCode": "th", "aqi": "usa_epa"},
  {"regionCode": "tr", "aqi": "usa_epa"},
  {"regionCode": "ug", "aqi": "usa_epa"},
  {"regionCode": "ua", "aqi": "usa_epa"},
  {"regionCode": "ae", "aqi": "usa_epa"},
  {"regionCode": "gb", "aqi": "usa_epa"},
  {"regionCode": "us", "aqi": "usa_epa"},
  {"regionCode": "ve", "aqi": "usa_epa"},
  {"regionCode": "vn", "aqi": "usa_epa"},
  {"regionCode": "vi", "aqi": "usa_epa"}
]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'airQualityByCoordinates',
      apiUrl:
          'https://airquality.googleapis.com/v1/currentConditions:lookup?key=YOUR_GOOGLE_API_KEY',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }

  static String? aqi(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.indexes[:].aqiDisplay''',
      ));
  static String? category(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.indexes[:].category''',
      ));
  static dynamic hr(dynamic response) => getJsonField(
        response,
        r'''$.healthRecommendations''',
      );
  static String? hr1(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.generalPopulation''',
      ));
  static String? hr2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.elderly''',
      ));
  static String? hr3(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.lungDiseasePopulation''',
      ));
  static String? hr4(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.heartDiseasePopulation''',
      ));
  static String? hr5(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.children''',
      ));
  static String? hr6(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.pregnantWomen''',
      ));
  static String? hr7(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.healthRecommendations.athletes''',
      ));
  static String? dominantPoll(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.indexes[:].dominantPollutant''',
      ));
  static int? aqiint(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.indexes[:].aqi''',
      ));
  static double? concentrationCO(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.pollutants[0].concentration.value''',
      ));
  static double? concentrationNO2(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.pollutants[1].concentration.value''',
      ));
  static double? concentrationO3(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.pollutants[2].concentration.value''',
      ));
  static double? concentrationSO2(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.pollutants[3].concentration.value''',
      ));
  static double? concentrationPM10(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.pollutants[4].concentration.value''',
      ));
  static double? concentrationPM25(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.pollutants[5].concentration.value''',
      ));
}

class GeocodingCall {
  static Future<ApiCallResponse> call({
    String? address = 'Milano',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'geocoding',
      apiUrl:
          'https://maps.googleapis.com/maps/api/geocode/json?address=$address&key=YOUR_GOOGLE_API_KEY',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'address': address,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: true,
      alwaysAllowBody: false,
    );
  }

  static dynamic coordinates(dynamic response) => getJsonField(
        response,
        r'''$.results[:].geometry.location''',
      );
  static double? lat(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.results[:].geometry.location.lat''',
      ));
  static double? lng(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.results[:].geometry.location.lng''',
      ));
}

class MapCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'map',
      apiUrl:
          'https://airquality.googleapis.com/v1/mapTypes/UAQI_INDIGO_PERSIAN/heatmapTiles/0/0/0?key=YOUR_GOOGLE_API_KEY',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class ReverseGeocodingCall {
  static Future<ApiCallResponse> call({
    String? latlng = '45.46,9.18',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'reverseGeocoding',
      apiUrl:
          'https://maps.googleapis.com/maps/api/geocode/json?latlng=$latlng&key=YOUR_GOOGLE_API_KEY',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'latlng': latlng,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class ProfilePicCall {
  static Future<ApiCallResponse> call() async {
    return ApiManager.instance.makeApiCall(
      callName: 'profilePic',
      apiUrl: 'https://api.api-ninjas.com/v1/randomimage?category=abstract',
      callType: ApiCallType.GET,
      headers: {
        'X-Api-Key': 'YOUR_API_NINJAS_KEY',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class PollutionMapInteractiveCall {
  static Future<ApiCallResponse> call({
    String? lat = '45.46',
    String? lng = '9.18',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'pollutionMapInteractive',
      apiUrl:
          'https://api.mapbox.com/styles/v1/YOUR_USERNAME/YOUR_STYLE_ID.html?access_token=YOUR_MAPBOX_TOKEN&zoomwheel=true&fresh=true#5.67/$lat/$lng',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'lat': lat,
        'lng': lng,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }
}

class PlaceAutocompleteCall {
  static Future<ApiCallResponse> call({
    String? input = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'placeAutocomplete',
      apiUrl:
          'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&types=(cities)&key=YOUR_GOOGLE_API_KEY',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'input': input,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      alwaysAllowBody: false,
    );
  }

  static List<String>? predictions(dynamic response) => (getJsonField(
        response,
        r'''$.predictions[:].structured_formatting.main_text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list);
  } catch (_) {
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar);
  } catch (_) {
    return isList ? '[]' : '{}';
  }
}
