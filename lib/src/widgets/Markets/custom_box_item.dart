import 'package:flutter/material.dart';

class CustomBoxItem extends StatefulWidget {
  final Map<String, dynamic> item;
  final Map<String, dynamic>? nextItem; // ✅ L'item suivant à révéler
  final int? selectedPrice;
  final bool isInitiallySelected;
  final ValueChanged<bool>? onReservationChanged;

  const CustomBoxItem({
    super.key,
    required this.item,
    this.nextItem,
    required this.selectedPrice,
    this.isInitiallySelected = false,
    this.onReservationChanged,
  });

  @override
  State<CustomBoxItem> createState() => _CustomBoxItemState();
}

class _CustomBoxItemState extends State<CustomBoxItem> {
  late bool isReserved;

  @override
  void initState() {
    super.initState();
    isReserved = widget.isInitiallySelected;
  }

  @override
  void didUpdateWidget(CustomBoxItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isInitiallySelected != oldWidget.isInitiallySelected) {
      setState(() {
        isReserved = widget.isInitiallySelected;
      });
    }
  }

  void _toggleReservation() {
    setState(() {
      isReserved = !isReserved;
    });
    widget.onReservationChanged?.call(isReserved);

    if (isReserved) {
      _showAddedToCartSnackBar();
    }
  }

  void _showAddedToCartSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${widget.item["zone"]} - Box ${widget.item["box"]} ajouté au panier',
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Future<void> _handleSwipe() async {
    _toggleReservation(); // ✅ Direct sans confirmation
  }

  Future<void> _handleButtonTap() async {
    _toggleReservation(); // ✅ Direct sans confirmation
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Dismissible(
          key: ValueKey('${widget.item["zone"]}_${widget.item["box"]}'),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isReserved ? Colors.red : Colors.green,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isReserved ? Icons.delete : Icons.add_shopping_cart,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(height: 4),
                Text(
                  isReserved ? 'Supprimer' : 'Ajouter',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          confirmDismiss: (_) async {
            _handleSwipe();
            return false; // ❌ empêche la disparition de la carte
          },
          child: Stack(
            children: [
              if (widget.nextItem != null)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 88,
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue.withOpacity(0.3)),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.storefront, color: Colors.blue),
                      ),
                      title: Text(
                        "${widget.nextItem!["zone"]} - Box ${widget.nextItem!["box"]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.blue,
                        ),
                      ),
                      subtitle: Text(
                        "Prix : ${widget.selectedPrice} Ar • Suivant",
                        style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(
                          Icons.visibility,
                          size: 16,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ),
              
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isReserved ? Colors.green.withOpacity(0.15) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isReserved ? Colors.green : Colors.grey.withOpacity(0.2),
                    width: isReserved ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isReserved 
                          ? Colors.green.withOpacity(0.2)
                          : Colors.grey.withOpacity(0.1),
                      blurRadius: isReserved ? 8 : 4,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isReserved 
                          ? Colors.green.withOpacity(0.2)
                          : Colors.deepOrange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      isReserved ? Icons.check_circle : Icons.storefront,
                      color: isReserved ? Colors.green : Colors.deepOrange,
                    ),
                  ),
                  title: Text(
                    '${widget.item["zone"]} - Box ${widget.item["box"]}',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: isReserved ? Colors.green[800] : const Color(0xFF0D4F2C),
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      isReserved
                          ? Row(
                              children: [
                                Icon(Icons.shopping_cart, 
                                     size: 16, 
                                     color: Colors.green[600]),
                                const SizedBox(width: 4),
                                const Expanded(
                                  child: Text(
                                    'Dans le panier',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.green,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Text(
                              'Prix: ${widget.selectedPrice} Ar',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                      const SizedBox(height: 4),
                      Text(
                        "Glissez pour ${isReserved ? 'supprimer' : 'ajouter'}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                  trailing: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) => 
                        ScaleTransition(scale: animation, child: child),
                    child: IconButton(
                      key: ValueKey(isReserved ? 'remove_button' : 'add_button'),
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isReserved 
                              ? Colors.red.withOpacity(0.1)
                              : Colors.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          isReserved ? Icons.remove_shopping_cart : Icons.add_shopping_cart,
                          color: isReserved ? Colors.red : Colors.green,
                          size: 20,
                        ),
                      ),
                      onPressed: _handleButtonTap,
                      tooltip: isReserved ? 'Retirer du panier' : 'Ajouter au panier',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
