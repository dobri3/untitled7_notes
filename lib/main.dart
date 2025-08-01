import 'package:flutter/material.dart';
import 'package:untitled7_notes/widgets/new_transaction.dart';
import 'package:untitled7_notes/widgets/transaction_list.dart';
import 'model/transaction.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.cyan,
        fontFamily: 'Tiny5',
        appBarTheme: AppBarTheme(
          toolbarTextStyle:
            ThemeData.light().textTheme.copyWith().bodyMedium,
          titleTextStyle: ThemeData.light().textTheme.copyWith().titleLarge,
        ),
      ),
      home: const MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Transaction> _listTransactions = [];

  List<Transaction> get _recentTransactions {
    return _listTransactions.where((element){
      return element.date.isAfter(DateTime.now().subtract(const Duration(days: 7),
      ),
      );
    }).toList();
  }

  void _addNewTransaction(
      String txTitle, double txAmount, DateTime chosenDate) {
    final newTx = Transaction(id: DateTime.now().toString(), title: txTitle, amount: txAmount, date: chosenDate);
    setState(() {
      _listTransactions.add(newTx);
    });
  }

  void _startAddNewTransaction(BuildContext ctx) {
    showModalBottomSheet(context: ctx, builder: (bCtx){
      return GestureDetector(
        onTap: () {},
        behavior: HitTestBehavior.opaque,
        child: NewTransaction(_addNewTransaction),
      );
    }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Практическая',
        style: TextStyle(
          fontSize: 20,
          color: Colors.white,
        )
        ),
        actions: [
          IconButton(onPressed: () => _startAddNewTransaction(context), icon: const Icon(Icons.add))
          ],
      ),
    body: SingleChildScrollView(
          child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TransactionList(_listTransactions)
    ],
    ),
          ),
    floatingActionButton: FloatingActionButton(
    child: const Icon(Icons.add),
    onPressed: () => _startAddNewTransaction(context),
    ),
    );
  }
}

