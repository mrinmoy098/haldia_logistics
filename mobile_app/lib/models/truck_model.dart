class TruckListing {
  final int id;
  final String driverName;
  final String driverPhone;
  final String truckType;
  final String fromLocation;
  final String toLocation;
  final String departureDate;
  final String timeWindow;
  final double price;

  TruckListing({
    required this.id,
    required this.driverName,
    required this.driverPhone,
    required this.truckType,
    required this.fromLocation,
    required this.toLocation,
    required this.departureDate,
    required this.timeWindow,
    required this.price,
  });

  factory TruckListing.fromJson(Map<String, dynamic> json) {
    return TruckListing(
      id: json['id'],
      driverName: json['driver_name'] ?? 'Driver',
      driverPhone: json['driver_phone'] ?? '',
      truckType: json['truck_type'],
      fromLocation: json['from_location'],
      toLocation: json['to_location'],
      departureDate: json['departure_date'],
      timeWindow: json['time_window'],
      price: double.parse(json['price'].toString()),
    );
  }
}