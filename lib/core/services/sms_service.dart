import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:permission_handler/permission_handler.dart';
import '../db/hive_service.dart';
import 'parser_service.dart';

class SmsService {
  final SmsQuery _query = SmsQuery();

  Future<bool> requestPermission() async {
    var status = await Permission.sms.status;
    if (status.isDenied) {
      status = await Permission.sms.request();
    }
    return status.isGranted;
  }

  Future<void> syncSms() async {
    if (!await Permission.sms.isGranted) return;

    final messages = await _query.querySms(
      kinds: [SmsQueryKind.inbox],
      count: 100, // Read last 100 messages for MVP
    );

    final existingTransactions = HiveService.getAllTransactions();
    
    for (var msg in messages) {
      if (msg.body == null) continue;

      // Basic duplicate check by looking at timestamp and body similarity
      // In a real app, we'd store the SMS ID or a hash
      bool alreadyExists = existingTransactions.any((t) => 
        t.timestamp.millisecondsSinceEpoch == msg.date?.millisecondsSinceEpoch);
      
      if (alreadyExists) continue;

      final transaction = ParserService.parseSms(msg.body!, msg.date ?? DateTime.now());
      if (transaction != null) {
        await HiveService.addTransaction(transaction);
      }
    }
  }
}
