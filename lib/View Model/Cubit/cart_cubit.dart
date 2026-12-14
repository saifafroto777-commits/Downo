import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/cart_line.dart';
import '../../Model/medicine.dart';
import '../../Services/local_storage.dart';

/// حالة السلة.
class CartState {
  const CartState({this.lines = const <CartLine>[]});

  final List<CartLine> lines;

  /// مجموع الأسعار.
  double get total {
    double sum = 0;
    for (final CartLine line in lines) {
      sum += line.lineTotal;
    }
    return sum;
  }

  /// عدد القطع (مش عدد الأنواع).
  int get count {
    int sum = 0;
    for (final CartLine line in lines) {
      sum += line.quantity;
    }
    return sum;
  }

  bool get isEmpty => lines.isEmpty;

  int quantityOf(String medicineId) {
    for (final CartLine line in lines) {
      if (line.medicine.id == medicineId) {
        return line.quantity;
      }
    }
    return 0;
  }
}

/// الـ ViewModel بتاع السلة: بيضيف ويشيل ويحسب الإجمالي،
/// وبيحفظ السلة على الجهاز بعد كل تغيير.
class CartCubit extends Cubit<CartState> {
  CartCubit(this._storage) : super(const CartState());

  final LocalStorage _storage;

  void loadFromStorage() {
    emit(CartState(lines: _storage.loadCart()));
  }

  void add(Medicine medicine) {
    final List<CartLine> lines = <CartLine>[...state.lines];
    final int index = _indexOf(lines, medicine.id);
    if (index == -1) {
      lines.add(CartLine(medicine: medicine, quantity: 1));
    } else {
      lines[index] = lines[index].copyWith(quantity: lines[index].quantity + 1);
    }
    _update(lines);
  }

  void increase(String medicineId) {
    final List<CartLine> lines = <CartLine>[...state.lines];
    final int index = _indexOf(lines, medicineId);
    if (index != -1) {
      lines[index] = lines[index].copyWith(quantity: lines[index].quantity + 1);
      _update(lines);
    }
  }

  void decrease(String medicineId) {
    final List<CartLine> lines = <CartLine>[...state.lines];
    final int index = _indexOf(lines, medicineId);
    if (index == -1) {
      return;
    }
    if (lines[index].quantity <= 1) {
      lines.removeAt(index);
    } else {
      lines[index] = lines[index].copyWith(quantity: lines[index].quantity - 1);
    }
    _update(lines);
  }

  void remove(String medicineId) {
    final List<CartLine> lines = <CartLine>[...state.lines];
    lines.removeWhere((CartLine line) => line.medicine.id == medicineId);
    _update(lines);
  }

  void clear() {
    _update(<CartLine>[]);
  }

  int _indexOf(List<CartLine> lines, String medicineId) {
    for (int i = 0; i < lines.length; i++) {
      if (lines[i].medicine.id == medicineId) {
        return i;
      }
    }
    return -1;
  }

  void _update(List<CartLine> lines) {
    emit(CartState(lines: lines));
    _storage.saveCart(lines);
  }
}
