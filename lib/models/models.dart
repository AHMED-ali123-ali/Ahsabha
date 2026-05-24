import 'package:flutter/material.dart';

class UserModel {
  final String id;
  final String name;
  final String meterNumber;
  final String? profileImageUrl;
  final String? idCardImageUrl;
  final String? meterImageUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.meterNumber,
    this.profileImageUrl,
    this.idCardImageUrl,
    this.meterImageUrl,
  });
}

enum ConsumptionLevel { low, medium, high }

class DeviceModel {
  final String id;
  final String name;
  final IconData icon;
  final double usageHours;
  final double consumptionPercentage;
  final ConsumptionLevel level;
  final String impactOnBill;

  DeviceModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.usageHours,
    required this.consumptionPercentage,
    required this.level,
    required this.impactOnBill,
  });
}

class ConsumptionRecord {
  final DateTime date;
  final double kwh;
  final List<String> activeDevices;

  ConsumptionRecord({
    required this.date,
    required this.kwh,
    required this.activeDevices,
  });
}

class NotificationModel {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
  });
}

class BillingPrediction {
  final double currentConsumption;
  final double expectedBill;
  final String mostConsumingDevice;

  BillingPrediction({
    required this.currentConsumption,
    required this.expectedBill,
    required this.mostConsumingDevice,
  });
}
