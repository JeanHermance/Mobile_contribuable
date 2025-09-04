import 'package:contribuable/src/widgets/common/styled_title.dart';
import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  final int total;

  const PaymentScreen({super.key, required this.total});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _name;
  String? _paymentMethod;

  void _confirmPayment() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              "Paiement de ${widget.total} Ar effectué par $_paymentMethod. Merci $_name !"),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context); // Retour au panier
      Navigator.pop(context); // Retour à la page principale
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: StyledTitle(title: "Paiement", color: Color(0xFF0D4F2C),fontSize: 28, letterSpacing:  -0.5,fontWeight: FontWeight.w400,),
        backgroundColor: Colors.green[100],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                "Montant à payer : ${widget.total} Ar",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // Champ nom
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Votre nom",
                  border: OutlineInputBorder(),
                ),
                validator: (val) =>
                    val == null || val.isEmpty ? "Veuillez entrer votre nom" : null,
                onSaved: (val) => _name = val,
              ),
              const SizedBox(height: 20),

              // Choix méthode de paiement
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Méthode de paiement",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "Carte Bancaire", child: Text("Carte Bancaire")),
                  DropdownMenuItem(value: "Mobile Money", child: Text("Mobile Money")),
                  DropdownMenuItem(value: "Chèque", child: Text("Chèque")),
                ],
                onChanged: (val) => setState(() => _paymentMethod = val),
                validator: (val) =>
                    val == null ? "Veuillez choisir un moyen de paiement" : null,
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _confirmPayment,
                child: const Text(
                  "Confirmer le paiement",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
