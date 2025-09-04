import 'package:contribuable/src/screens/payement_screen.dart';
import 'package:contribuable/src/widgets/common/confirmation_dialog.dart';
import 'package:contribuable/src/widgets/common/empty_view.dart';
import 'package:contribuable/src/widgets/common/styled_title.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> reservedItems;
  final int? selectedPrice;
  final Function(Map<String, dynamic>)? onItemRemoved;

  const CartScreen({
    super.key,
    required this.reservedItems,
    required this.selectedPrice,
    this.onItemRemoved,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late List<Map<String, dynamic>> currentItems;

  @override
  void initState() {
    super.initState();
    currentItems = List.from(widget.reservedItems);
  }

  int _calculateTotal() => (widget.selectedPrice ?? 0) * currentItems.length;

  ///  Afficher la confirmation avant suppression
  Future<bool> _showRemovalConfirmation(Map<String, dynamic> item) async {
    return await showDialog<bool>(
          context: context,
          builder: (_) => ConfirmDialog(
            title: "Confirmer la suppression",
            message:
                'Voulez-vous vraiment retirer "${item["zone"]} - Box ${item["box"]}" de votre panier ?',
            confirmText: "Supprimer",
            cancelText: "Annuler",
          ),
        ) ??
        false;
  }

  void _removeItem(Map<String, dynamic> item) {
    setState(() => currentItems.remove(item));

    // Notifier le parent si besoin
    widget.onItemRemoved?.call(item);

    // SnackBar avec option d'annulation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.delete, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text('${item["zone"]} - Box ${item["box"]} retiré du panier',
                  style: const TextStyle(fontSize: 14)),
            ),
          ],
        ),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        action: SnackBarAction(
          label: 'Annuler',
          textColor: Colors.white,
          onPressed: () {
            setState(() => currentItems.add(item));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = _calculateTotal();

    return Scaffold(
      appBar: AppBar(
        title: StyledTitle(title: "Mon panier (${currentItems.length})", color: Color(0xFF0D4F2C),fontSize: 28, letterSpacing:  -0.5,fontWeight: FontWeight.w400,),
        backgroundColor: Colors.green[100],
      ),
      body: currentItems.isEmpty
          ? const EmptyView(
            icon: Icons.shopping_cart_outlined,
            title: "Votre panier est vide",
            description: "Ajoutez des articles depuis la page des marchés",
            iconColor: Colors.grey,
          )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: currentItems.length,
                    itemBuilder: (context, index) {
                      final item = currentItems[index];
                      return Dismissible(
                        key: ValueKey('${item["zone"]}_${item["box"]}_cart'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.delete, color: Colors.white, size: 28),
                              SizedBox(height: 4),
                              Text(
                                "Supprimer",
                                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        confirmDismiss: (_) async {
                          final confirm = await _showRemovalConfirmation(item);
                          if (confirm) _removeItem(item);
                          return false;
                        },
                        child: Card(
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            leading: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.deepOrange.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.storefront, color: Colors.deepOrange),
                            ),
                            title: Text("${item["zone"]} - Box ${item["box"]}",
                                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text("Prix : ${widget.selectedPrice} Ar"),
                                const SizedBox(height: 4),
                                const Text(
                                  "Glissez vers la gauche pour supprimer",
                                  style: TextStyle(fontSize: 12, color: Colors.grey, fontStyle: FontStyle.italic),
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                final confirm = await _showRemovalConfirmation(item);
                                if (confirm) _removeItem(item);
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    border: Border(top: BorderSide(color: Colors.grey.shade300)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -2))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total (${currentItems.length} article${currentItems.length > 1 ? 's' : ''})",
                            style: const TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                          Text(
                            "$total Ar",
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: currentItems.isEmpty ? Colors.grey : Color(0xFF0D4F2C),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: currentItems.isEmpty
                            ? null
                            : () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => PaymentScreen(total: total)),
                                );
                              },
                        icon: const Icon(Icons.payment, color: Colors.white),
                        label: const Text("Procéder au paiement",
                            style: TextStyle(fontSize: 16, color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
