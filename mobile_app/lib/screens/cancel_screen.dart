import 'package:flutter/material.dart';
import '../services/api_service.dart';

class CancelScreen extends StatefulWidget {
  final int bookingId;

  const CancelScreen({super.key, required this.bookingId});

  @override
  State<CancelScreen> createState() => _CancelScreenState();
}

class _CancelScreenState extends State<CancelScreen> {
  bool _isLoading = false;
  String _responseMessage = '';

  void _handleCancellation(String cancelledBy) async {
    setState(() => _isLoading = true);
    try {
      final res = await ApiService.cancelBooking(widget.bookingId, cancelledBy);
      setState(() {
        _responseMessage = res['success'] == true
            ? 'Cancelled! Refund Amount: ₹${res['refundAmount']}'
            : 'Cancellation failed';
      });
    } catch (e) {
      setState(() => _responseMessage = 'Error connecting to server');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cancel Trip & Refund')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Booking ID: #${widget.bookingId}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, minimumSize: const Size.fromHeight(45)),
              onPressed: () => _handleCancellation('CLIENT'),
              child: const Text('Cancel as Client'),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size.fromHeight(45)),
              onPressed: () => _handleCancellation('DRIVER'),
              child: const Text('Cancel as Driver'),
            ),
            const SizedBox(height: 30),
            if (_isLoading) const CircularProgressIndicator(),
            if (_responseMessage.isNotEmpty)
              Text(_responseMessage, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}