import 'package:flutter/material.dart';
import '../../models/models.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = [
      DeviceModel(
        id: '1',
        name: 'تكييف',
        icon: Icons.ac_unit,
        usageHours: 8,
        consumptionPercentage: 45,
        level: ConsumptionLevel.high,
        impactOnBill: 'مرتفع جداً',
      ),
      DeviceModel(
        id: '2',
        name: 'سخان',
        icon: Icons.hot_tub,
        usageHours: 2,
        consumptionPercentage: 20,
        level: ConsumptionLevel.high,
        impactOnBill: 'مرتفع',
      ),
      DeviceModel(
        id: '3',
        name: 'ثلاجة',
        icon: Icons.kitchen,
        usageHours: 24,
        consumptionPercentage: 15,
        level: ConsumptionLevel.medium,
        impactOnBill: 'متوسط',
      ),
      DeviceModel(
        id: '4',
        name: 'غسالة',
        icon: Icons.local_laundry_service,
        usageHours: 1,
        consumptionPercentage: 10,
        level: ConsumptionLevel.low,
        impactOnBill: 'منخفض',
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Theme.of(context).primaryColor, Colors.blue.shade800],
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'الفاتورة المتوقعة',
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                    Text(
                      '450.00 ج.م',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ملخص الاستهلاك',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      _buildSummaryCard(
                        context,
                        'الاستهلاك الحالي',
                        '120 kWh',
                        Icons.bolt,
                        Colors.orange,
                      ),
                      _buildSummaryCard(
                        context,
                        'أكثر جهاز استهلاكاً',
                        'التكييف',
                        Icons.ac_unit,
                        Colors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  const Text(
                    'الأجهزة الأكثر استهلاكاً',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final device = devices[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: _getLevelColor(device.level).withOpacity(0.1),
                      child: Icon(device.icon, color: _getLevelColor(device.level)),
                    ),
                    title: Text(device.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('مدة التشغيل: ${device.usageHours} ساعات'),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${device.consumptionPercentage}%',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          device.impactOnBill,
                          style: TextStyle(color: _getLevelColor(device.level), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              },
              childCount: devices.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 5),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Color _getLevelColor(ConsumptionLevel level) {
    switch (level) {
      case ConsumptionLevel.high:
        return Colors.red;
      case ConsumptionLevel.medium:
        return Colors.orange;
      case ConsumptionLevel.low:
        return Colors.green;
    }
  }
}
