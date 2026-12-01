import 'package:flutter/material.dart';
import 'tax_calculator.dart';
import 'tax_guide_screen.dart';

class ResultScreen extends StatelessWidget {
  final TaxData data;
  final String employmentType;
  final bool isYearly;

  const ResultScreen({
    required this.data,
    required this.employmentType,
    required this.isYearly,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String period = isYearly ? 'Yearly' : 'Monthly';

    return Scaffold(
      appBar: AppBar(
        title: Text('$period Result'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.teal.shade200),
              ),
              child: Column(
                children: [
                  Text('$period Net Salary ($employmentType)'),
                  const SizedBox(height: 6),
                  Text(
                    '\$${data.netSalary.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Gross Salary: \$${data.grossSalary.toStringAsFixed(2)}'),
                  const SizedBox(height: 6),
                  Text('Type Deduction: -\$${data.typeDeduction.toStringAsFixed(2)}'),
                  const SizedBox(height: 6),
                  Text('Health (3%): -\$${data.healthDeduction.toStringAsFixed(2)}'),
                  const SizedBox(height: 6),
                  Text('Pension (5%): -\$${data.pensionDeduction.toStringAsFixed(2)}'),
                  const SizedBox(height: 6),
                  Text('Taxable Income: \$${data.taxableIncome.toStringAsFixed(2)}'),
                  const SizedBox(height: 6),
                  Text('Tax: -\$${data.taxAmount.toStringAsFixed(2)}'),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TaxGuideScreen(),
                  ),
                );
              },
              child: const Text('Tax Guide'),
            ),
          ],
        ),
      ),
    );
  }
}