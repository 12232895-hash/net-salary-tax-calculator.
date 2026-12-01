import 'package:flutter/material.dart';

class TaxGuideScreen extends StatelessWidget {
  const TaxGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tax Guide'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Tax Brackets',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.teal.shade100),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Up to \$10,000 -> 0%'),
                SizedBox(height: 4),
                Text('\$10,001 to \$30,000 -> 10%'),
                SizedBox(height: 4),
                Text('\$30,001 to \$60,000 -> 20%'),
                SizedBox(height: 4),
                Text('Above \$60,000 -> 30%'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Deductions',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.teal.shade100),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=200&q=80',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text('Full-Time 0% | Part-Time 2% | Freelance 5%'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Image.network(
                      'https://plus.unsplash.com/premium_photo-1673953509975-576678fa6710?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text('Health Insurance: 3%'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Image.network(
                      'https://media.istockphoto.com/id/2269663152/photo/unstable-pension-system-and-financial-risk.webp?a=1&b=1&s=612x612&w=0&k=20&c=YSekKhOgvZCxo5itQM-BNzA6W7_yFxSiEE_Tq_SFpTo=',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text('Pension Fund: 5%'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}