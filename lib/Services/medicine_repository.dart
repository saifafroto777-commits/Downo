import 'package:cloud_firestore/cloud_firestore.dart';

import '../Model/medicine.dart';
import 'firebase_service.dart';
import 'mock_medicines.dart';

/// مصدر بيانات الأدوية.
///
/// لو فايربيز متوصلة و collection اسمها `medicines` فيها داتا، بنقرا منها.
/// غير كده بنعرض الداتا المحلية من [MockMedicines].
class MedicineRepository {
  Future<List<Medicine>> loadMedicines() async {
    if (!FirebaseBootstrap.isReady) {
      return MockMedicines.all;
    }
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot =
          await FirebaseFirestore.instance.collection('medicines').get();
      if (snapshot.docs.isEmpty) {
        return MockMedicines.all;
      }
      final List<Medicine> medicines = <Medicine>[];
      for (final QueryDocumentSnapshot<Map<String, dynamic>> doc
          in snapshot.docs) {
        medicines.add(Medicine.fromMap(doc.id, doc.data()));
      }
      return medicines;
    } catch (_) {
      // مفيش صلاحية أو مفيش إنترنت: منكمل بالداتا المحلية
      return MockMedicines.all;
    }
  }
}
