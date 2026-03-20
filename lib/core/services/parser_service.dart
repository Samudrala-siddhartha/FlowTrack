import 'package:uuid/uuid.dart';
import '../../models/transaction_model.dart';

class ParserService {
  static TransactionModel? parseSms(String body, DateTime date) {
    // Filter keywords
    final keywords = ["debited", "credited", "paid", "UPI", "txn"];
    bool isTransaction = keywords.any((k) => body.toLowerCase().contains(k.toLowerCase()));
    if (!isTransaction) return null;

    // Extract Amount
    // Matches ₹100, ₹ 100, INR 100, Rs 100
    final amountRegex = RegExp(r'(?:₹|Rs|INR)\s?(\d+(?:\.\d+)?)', caseSensitive: false);
    final amountMatch = amountRegex.firstMatch(body);
    if (amountMatch == null) return null;
    
    double amount = double.tryParse(amountMatch.group(1) ?? '0') ?? 0;
    if (amount == 0) return null;

    // Detect Type
    String type = 'debit';
    if (body.toLowerCase().contains('credited')) {
      type = 'credit';
    }

    // Extract Merchant
    String merchant = 'Unknown Merchant';
    final merchantRegex = RegExp(r'to\s+([^.]+)', caseSensitive: false);
    final merchantMatch = merchantRegex.firstMatch(body);
    if (merchantMatch != null) {
      merchant = merchantMatch.group(1)!.trim();
      // Clean up merchant name (take first few words or until common delimiters)
      merchant = merchant.split(RegExp(r'[\n,]'))[0].trim();
    } else if (body.toLowerCase().contains('paid at')) {
       final paidAtRegex = RegExp(r'paid at\s+([^.]+)', caseSensitive: false);
       final paidAtMatch = paidAtRegex.firstMatch(body);
       if (paidAtMatch != null) merchant = paidAtMatch.group(1)!.trim();
    }

    return TransactionModel(
      id: const Uuid().v4(),
      amount: amount,
      merchant: merchant,
      type: type,
      timestamp: date,
    );
  }
}
