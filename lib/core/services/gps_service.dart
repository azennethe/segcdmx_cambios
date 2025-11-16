class GpsService {
  static final GpsService instance = GpsService._();
  GpsService._();

  /// Retorna coordenadas mock.
  Future<Map<String, double>> getCurrentLocation() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return {"latitude": 19.432608, "longitude": -99.133209}; // Ciudad de México
  }
}
