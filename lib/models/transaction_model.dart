import 'package:hive/hive.dart';

part 'transaction_model.g.dart';

@HiveType(typeId: 0)
class TransactionModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final double amount;

  @HiveField(2)
  final String merchant;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final String? upiId;

  @HiveField(5)
  final String type; // debit or credit

  @HiveField(6)
  final DateTime timestamp;

  @HiveField(7)
  final String status;

  TransactionModel({
    required this.id,
    required this.amount,
    required this.merchant,
    this.category = 'other',
    this.upiId,
    required this.type,
    required this.timestamp,
    this.status = 'processed',
  });
}
