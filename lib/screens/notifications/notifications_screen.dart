import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'title': 'زيادة غير طبيعية في الاستهلاك',
        'message': 'تم ملاحظة زيادة بنسبة 20% في استهلاك اليوم مقارنة بالأمس.',
        'time': 'منذ ساعتين',
        'icon': Icons.warning_amber_rounded,
        'color': Colors.orange,
      },
      {
        'title': 'تنبيه جهاز عالي الاستهلاك',
        'message': 'التكييف يعمل منذ 10 ساعات متواصلة.',
        'time': 'منذ 5 ساعات',
        'icon': Icons.bolt,
        'color': Colors.red,
      },
      {
        'title': 'نصيحة لتوفير الكهرباء',
        'message': 'استخدام الستائر العازلة يساعد في تقليل عمل التكييف بنسبة 15%.',
        'time': 'منذ يوم',
        'icon': Icons.lightbulb_outline,
        'color': Colors.green,
      },
      {
        'title': 'توقع الفاتورة الشهرية',
        'message': 'بناءً على استهلاكك الحالي، من المتوقع أن تصل فاتورتك إلى 450 ج.م.',
        'time': 'منذ يومين',
        'icon': Icons.receipt_long,
        'color': Colors.blue,
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('الإشعارات')),
      body: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: (item['color'] as Color).withOpacity(0.1),
              child: Icon(item['icon'] as IconData, color: item['color'] as Color),
            ),
            title: Text(
              item['title'] as String,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5),
                Text(item['message'] as String),
                const SizedBox(height: 5),
                Text(
                  item['time'] as String,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            isThreeLine: true,
            onTap: () {},
          );
        },
      ),
    );
  }
}
