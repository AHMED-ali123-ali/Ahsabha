import '../models/models.dart';

class AIEngine {
  /// Simulates bill prediction based on current consumption and device usage patterns
  static BillingPrediction predictBill(List<DeviceModel> devices, List<ConsumptionRecord> history) {
    double currentTotalKwh = 0;
    for (var record in history) {
      currentTotalKwh += record.kwh;
    }

    // Simple AI simulation: Predict based on average daily consumption
    double avgDailyKwh = history.isNotEmpty ? currentTotalKwh / history.length : 5.0;
    double expectedMonthlyKwh = avgDailyKwh * 30;
    
    // Egyptian electricity slabs simulation (simplified)
    double expectedBill = _calculateEgyptianBill(expectedMonthlyKwh);

    // Find most consuming device
    DeviceModel mostConsuming = devices.reduce((a, b) => a.consumptionPercentage > b.consumptionPercentage ? a : b);

    return BillingPrediction(
      currentConsumption: currentTotalKwh,
      expectedBill: expectedBill,
      mostConsumingDevice: mostConsuming.name,
    );
  }

  static double _calculateEgyptianBill(double kwh) {
    if (kwh <= 50) return kwh * 0.58;
    if (kwh <= 100) return (50 * 0.58) + ((kwh - 50) * 0.68);
    if (kwh <= 200) return kwh * 0.83;
    if (kwh <= 350) return (200 * 0.83) + ((kwh - 200) * 1.25);
    if (kwh <= 650) return (200 * 0.83) + (150 * 1.25) + ((kwh - 350) * 1.40);
    return kwh * 1.65; // Highest slab
  }

  static List<String> detectAnomalies(double currentUsage, double avgUsage) {
    List<String> alerts = [];
    if (currentUsage > avgUsage * 1.5) {
      alerts.add('زيادة كبيرة في الاستهلاك المعتاد المكتشفة اليوم');
    }
    return alerts;
  }
}
