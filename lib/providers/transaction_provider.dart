import 'package:flutter/material.dart';
import '../core/db/hive_service.dart';
import '../models/transaction_model.dart';

class TransactionProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];
  bool _isLoading = false;

  List<TransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;

  Future<void> loadTransactions() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _transactions = HiveService.getAllTransactions();
    } catch (e) {
      debugPrint('Error loading transactions: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> syncAndLoad(SmsService smsService) async {
    _isLoading = true;
    notifyListeners();

    try {
      await smsService.syncSms();
      _transactions = HiveService.getAllTransactions();
    } catch (e) {
      debugPrint('Error syncing/loading: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  double getTodayTotal() {
    final now = DateTime.now();
    return _transactions
        .where((t) =>
            t.type == 'debit' &&
            t.timestamp.year == now.year &&
            t.timestamp.month == now.month &&
            t.timestamp.day == now.day)
        .fold(0, (sum, t) => sum + t.amount);
  }

  List<TransactionModel> getRecentTransactions({int limit = 5}) {
    return _transactions.take(limit).toList();
  }

  Future<void> refresh() async {
    await loadTransactions();
  }
}
