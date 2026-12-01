import 'package:flutter/material.dart';
import 'result_screen.dart';
import 'tax_calculator.dart';
import 'tax_guide_screen.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final TextEditingController salaryController = TextEditingController();
  String employmentType = 'Full-Time';
  bool isYearly = false;
  bool healthInsurance = true;
  bool pensionFund = false;
  String errorText = '';

  void calculateAndOpen() {
    double? value = double.tryParse(salaryController.text.trim());
    if (value == null || value <= 0) {
      setState(() {
        errorText = 'Please enter a valid salary';
      });
      return;
    }

    setState(() {
      errorText = '';
    });

    TaxData data = calculateSalary(
      salary: value,
      employmentType: employmentType,
      isYearly: isYearly,
      healthInsurance: healthInsurance,
      pensionFund: pensionFund,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          data: data,
          employmentType: employmentType,
          isYearly: isYearly,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Salary & Tax Calculator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TaxGuideScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.teal.shade100),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: salaryController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Salary',
                  filled: true,
                  fillColor: Colors.teal.shade50,
                  border: const OutlineInputBorder(),
                ),
              ),
              if (errorText.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    errorText,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              const SizedBox(height: 12),
              DropdownButton<String>(
                isExpanded: true,
                value: employmentType,
                items: const [
                  DropdownMenuItem(value: 'Full-Time', child: Text('Full-Time')),
                  DropdownMenuItem(value: 'Part-Time', child: Text('Part-Time')),
                  DropdownMenuItem(value: 'Freelance', child: Text('Freelance')),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      employmentType = val;
                    });
                  }
                },
              ),
              SwitchListTile(
                title: const Text('Yearly (x12)'),
                activeColor: Colors.teal,
                value: isYearly,
                onChanged: (val) {
                  setState(() {
                    isYearly = val;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Health Insurance (3%)'),
                activeColor: Colors.teal,
                value: healthInsurance,
                onChanged: (val) {
                  setState(() {
                    healthInsurance = val;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Pension Fund (5%)'),
                activeColor: Colors.teal,
                value: pensionFund,
                onChanged: (val) {
                  setState(() {
                    pensionFund = val;
                  });
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: calculateAndOpen,
                  child: const Text('Calculate'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}