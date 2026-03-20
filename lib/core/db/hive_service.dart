import 'package:hive_flutter/hive_flutter.dart';
import '../../models/transaction_model.dart';

class HiveService {
  static const String boxName = 'transactions_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TransactionModelAdapter());
    }
    await Hive.openBox<TransactionModel>(boxName);
  }

  static Box<TransactionModel> getBox() {
    return Hive.box<TransactionModel>(boxName);
  }

  static Future<void> addTransaction(TransactionModel transaction) async {
    final box = getBox();
    await box.put(transaction.id, transaction);
  }

  static List<TransactionModel> getAllTransactions() {
    final box = getBox();
    return box.values.toList()..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }
}
