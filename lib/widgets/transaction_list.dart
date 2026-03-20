import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';

class TransactionList extends StatelessWidget {
  final List<TransactionModel> transactions;
  final bool shrinkWrap;

  const TransactionList({
    super.key,
    required this.transactions,
    this.shrinkWrap = false,
  });

  @override
  Widget build(BuildContext context) {
    if (transactions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text('No transactions found'),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      itemCount: transactions.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final tx = transactions[index];
        final isDebit = tx.type == 'debit';
        final dateStr = DateFormat('MMM dd, hh:mm a').format(tx.timestamp);

        return ListTile(
          leading: CircleAvatar(
            backgroundColor: isDebit ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
            child: Icon(
              isDebit ? Icons.arrow_outward : Icons.arrow_downward,
              color: isDebit ? Colors.red : Colors.green,
              size: 20,
            ),
          ),
          title: Text(
            tx.merchant,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(dateStr, style: const TextStyle(fontSize: 12)),
          trailing: Text(
            '${isDebit ? "-" : "+"}₹${tx.amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isDebit ? Colors.red : Colors.green,
              fontSize: 16,
            ),
          ),
        );
      },
    );
  }
}
