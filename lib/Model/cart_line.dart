import 'medicine.dart';

/// سطر واحد في السلة: الدوا + الكمية.
class CartLine {
  const CartLine({required this.medicine, required this.quantity});

  final Medicine medicine;
  final int quantity;

  /// سعر السطر = سعر الدوا × الكمية.
  double get lineTotal => medicine.price * quantity;

  CartLine copyWith({int? quantity}) {
    return CartLine(medicine: medicine, quantity: quantity ?? this.quantity);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'quantity': quantity,
      'medicine': medicine.toMap()..['id'] = medicine.id,
    };
  }

  factory CartLine.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> medicineMap =
        (json['medicine'] as Map<String, dynamic>?) ?? <String, dynamic>{};
    return CartLine(
      medicine: Medicine.fromMap(
        (medicineMap['id'] ?? '') as String,
        medicineMap,
      ),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
    );
  }
}
