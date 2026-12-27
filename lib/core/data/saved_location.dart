class SavedLocation {
  final int id;
  final String name;
  final String country;
  final String? region;
  final double latitude;
  final double longitude;

  const SavedLocation({
    required this.id,
    required this.name,
    required this.country,
    this.region,
    required this.latitude,
    required this.longitude,
  });

  factory SavedLocation.fromJson(Map<String, dynamic> json) {
    return SavedLocation(
      id: json['id'] as int,
      name: json['name'] as String,
      country: json['country'] as String? ?? '',
      region: json['admin1'] as String?,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'country': country,
        'admin1': region,
        'latitude': latitude,
        'longitude': longitude,
      };

  String get subtitle => [region, country]
      .where((e) => e != null && e.isNotEmpty)
      .join(', ');
}