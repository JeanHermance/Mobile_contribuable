import 'package:flutter/material.dart';

class PayementHistoryTab extends StatelessWidget {
  
  const PayementHistoryTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Historique des paiements"),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          "Aucun historique de paiement disponible.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }
}
