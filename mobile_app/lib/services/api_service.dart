import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/truck_model.dart';

class ApiService {
  // আপনার ব্যাকএন্ড সার্ভারের URL
  static const String baseUrl = 'http://localhost:5000/api';

  // RedBus স্টাইলে ট্রাক সার্চ API
  static Future<List<TruckListing>> searchTrucks(String from, String to, String date) async {
    final url = Uri.parse('$baseUrl/trucks/search?from=$from&to=$to&date=$date');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List list = data['data'];
      return list.map((item) => TruckListing.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load trucks');
    }
  }

  // ক্যানসেলেশন ও রিফান্ড API
  static Future<Map<String, dynamic>> cancelBooking(int bookingId, String cancelledBy) async {
    final url = Uri.parse('$baseUrl/bookings/cancel');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'bookingId': bookingId, 'cancelledBy': cancelledBy}),
    );
    return jsonDecode(response.body);
  }
}