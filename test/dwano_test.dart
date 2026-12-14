import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dwano/Model/cart_line.dart';
import 'package:dwano/Model/medicine.dart';
import 'package:dwano/Services/local_storage.dart';
import 'package:dwano/Services/mock_medicines.dart';
import 'package:dwano/View Model/Cubit/cart_cubit.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('الدوا بيتقرا ويتكتب في Firestore صح', () {
    final Medicine medicine = Medicine.fromMap('paracetamol', <String, dynamic>{
      'nameAr': 'باراسيتامول',
      'nameEn': 'Paracetamol',
      'strength': '500 mg',
      'price': 25,
      'isAvailable': false,
      'category': 'medicines',
      'descriptionAr': 'مسكن',
      'descriptionEn': 'Pain reliever',
    });

    expect(medicine.name(true), 'باراسيتامول');
    expect(medicine.name(false), 'Paracetamol');
    expect(medicine.price, 25);
    expect(medicine.isAvailable, isFalse);
    expect(medicine.toMap()['category'], 'medicines');
  });

  test('الداتا المحلية فيها الناقص والمتوفر', () {
    const List<Medicine> all = MockMedicines.all;
    final int missing = all.where((Medicine m) => !m.isAvailable).length;
    final int available = all.where((Medicine m) => m.isAvailable).length;

    expect(all.length, greaterThan(10));
    expect(missing, greaterThan(0));
    expect(available, greaterThan(0));
  });

  test('السلة بتضيف وبتزود وبتشيل وبتجمع', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LocalStorage storage = await LocalStorage.open();
    final CartCubit cart = CartCubit(storage);

    final Medicine medicine = MockMedicines.all.first;
    cart.add(medicine);
    cart.add(medicine);
    expect(cart.state.count, 2);
    expect(cart.state.total, medicine.price * 2);
    expect(cart.state.quantityOf(medicine.id), 2);

    cart.decrease(medicine.id);
    expect(cart.state.count, 1);

    cart.remove(medicine.id);
    expect(cart.state.isEmpty, isTrue);

    cart.close();
  });

  test('السلة بتتحفظ وترجع من الجهاز', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final LocalStorage storage = await LocalStorage.open();
    final Medicine medicine = MockMedicines.all.first;

    await storage.saveCart(<CartLine>[
      CartLine(medicine: medicine, quantity: 3),
    ]);

    final List<CartLine> loaded = storage.loadCart();
    expect(loaded.length, 1);
    expect(loaded.first.quantity, 3);
    expect(loaded.first.medicine.nameAr, medicine.nameAr);
  });
}
