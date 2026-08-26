import 'package:flutter/material.dart';

class BookingScreen extends StatefulWidget {
  final String truckType;
  final String timeWindow;
  final double price;

  const BookingScreen({
    super.key,
    required this.truckType,
    required this.timeWindow,
    required this.price,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Truck Booking')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Truck Type: ${widget.truckType}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('Pickup Window: ${widget.timeWindow}', style: const TextStyle(fontSize: 16, color: Colors.blue)),
                    const SizedBox(height: 8),
                    Text('Total Fare: ₹${widget.price}', style: const TextStyle(fontSize: 18, color: Colors.green, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Cancellation Rules:', style: TextStyle(fontWeight: FontWeight.bold)),
            const Text('• Cancel ≥ 3 days before pickup: 60% Refund'),
            const Text('• Cancel < 3 days before pickup: 0% Refund'),
            const Text('• Driver Cancelled: Full Freight Refund (Excl. Tax/Fee)'),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Booking Successful!')),
                );
              },
              child: const Text('Pay Advance & Book', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}