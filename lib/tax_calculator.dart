class TaxData {
  double grossSalary;
  double typeDeduction;
  double healthDeduction;
  double pensionDeduction;
  double taxableIncome;
  double taxAmount;
  double netSalary;

  TaxData({
    required this.grossSalary,
    required this.typeDeduction,
    required this.healthDeduction,
    required this.pensionDeduction,
    required this.taxableIncome,
    required this.taxAmount,
    required this.netSalary,
  });
}

TaxData calculateSalary({
  required double salary,
  required String employmentType,
  required bool isYearly,
  required bool healthInsurance,
  required bool pensionFund,
}) {
  double gross = salary;
  if (isYearly) {
    gross = salary * 12;
  }

  double typeRate = 0;
  if (employmentType == 'Part-Time') {
    typeRate = 0.02;
  } else if (employmentType == 'Freelance') {
    typeRate = 0.05;
  }

  double typeDeduction = gross * typeRate;
  double healthDeduction = healthInsurance ? gross * 0.03 : 0;
  double pensionDeduction = pensionFund ? gross * 0.05 : 0;

  double taxable = gross - typeDeduction - healthDeduction - pensionDeduction;
  if (taxable < 0) {
    taxable = 0;
  }

  double tax = 0;
  if (taxable <= 10000) {
    tax = 0;
  } else if (taxable <= 30000) {
    tax = (taxable - 10000) * 0.10;
  } else if (taxable <= 60000) {
    tax = (20000 * 0.10) + ((taxable - 30000) * 0.20);
  } else {
    tax = (20000 * 0.10) + (30000 * 0.20) + ((taxable - 60000) * 0.30);
  }

  double net = gross - typeDeduction - healthDeduction - pensionDeduction - tax;
  if (net < 0) {
    net = 0;
  }

  return TaxData(
    grossSalary: gross,
    typeDeduction: typeDeduction,
    healthDeduction: healthDeduction,
    pensionDeduction: pensionDeduction,
    taxableIncome: taxable,
    taxAmount: tax,
    netSalary: net,
  );
}