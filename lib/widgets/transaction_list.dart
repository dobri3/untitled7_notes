import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../model/transaction.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  const TransactionList(this.transactions, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: transactions.isEmpty
        ? Column(
      children: [
        Text('Нет заметок',
        style: Theme.of(context).textTheme.titleLarge,),
        const SizedBox(height: 10,),
        SizedBox(
          height: 200,
          child: Image.asset('assets/images/1.jpg',
              fit: BoxFit.cover))
        // может лучше fill? чтобы во всю ширину
      ],
    )
          :ListView.builder(itemBuilder: (ctx, index){
            return Card(
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).primaryColor,
                        width: 2)),
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      '${transactions[index].amount.toStringAsFixed(2)} руб',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(transactions[index].title,
                      style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(DateFormat('dd-MM-yyyy').format(transactions[index].date),
                      style: const TextStyle(color: Colors.blueGrey)),
                    ])
                ],
              ),
            );
      },
        itemCount: transactions.length,
      )
    );
  }
}
