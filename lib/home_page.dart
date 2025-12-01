import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.blue.shade800,
            child: const Text('N', style: TextStyle(color: Colors.white)),
          ),
        ),
        title: const Text(
          'Welcome back, Nirjhar Sikder',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.grey.shade800),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBalanceCard(),
            const SizedBox(height: 24),
            _buildFinanceRow(),
            const SizedBox(height: 32),
            Text(
              'Recent Transactions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 16),
            _buildTransactionList(),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      color: Colors.blue.shade800,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Balance',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text(
                  '\$12,345.67',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: FloatingActionButton(
                onPressed: () {},
                mini: true,
                backgroundColor: Colors.white,
                child: Icon(Icons.add, color: Colors.blue.shade800),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFinanceRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildFinanceItem(Icons.arrow_downward, 'Income', '\$2,500', Colors.green),
        _buildFinanceItem(Icons.arrow_upward, 'Expense', '\$1,200', Colors.red),
        _buildFinanceItem(Icons.account_balance_wallet, 'Savings', '\$5,000', Colors.blue),
      ],
    );
  }

  Widget _buildFinanceItem(IconData icon, String title, String amount, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(title, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
        const SizedBox(height: 4),
        Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }

  Widget _buildTransactionList() {
    final transactions = [
      {'icon': Icons.shopping_cart, 'title': 'Shopping', 'subtitle': 'Amazon', 'amount': '-\$75.50'},
      {'icon': Icons.receipt, 'title': 'Subscription', 'subtitle': 'Netflix', 'amount': '-\$15.99'},
      {'icon': Icons.work, 'title': 'Salary', 'subtitle': 'Company Inc.', 'amount': '+\$2,500.00'},
      {'icon': Icons.restaurant, 'title': 'Food', 'subtitle': 'Starbucks', 'amount': '-\$8.25'},
    ];

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        final isIncome = (transaction['amount'] as String).startsWith('+');
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.grey.shade200,
            child: Icon(transaction['icon'] as IconData, color: Colors.grey.shade800),
          ),
          title: Text(transaction['title'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(transaction['subtitle'] as String),
          trailing: Text(
            transaction['amount'] as String,
            style: TextStyle(
              color: isIncome ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        );
      },
    );
  }
}