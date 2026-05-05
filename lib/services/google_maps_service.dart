import 'package:google_maps_apis/geocoding.dart';

class GoogleMapsService {
  Future<GeocodingResponse> getAddress({
    required double lat,
    required double lng,
  }) async {
    final geocoding = GoogleMapsGeocoding(
      apiKey: "AIzaSyCs_1hrO1OYvHyk07F21PG9hYwBY3Q7rLY",
    );
    final response = await geocoding.searchByLocation(
      Location(lat: lat, lng: lng),
    );
    return response;
  }
}
