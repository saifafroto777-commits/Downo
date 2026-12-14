import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Model/medicine.dart';
import '../../Services/medicine_repository.dart';

enum MedicinesStatus { loading, ready, error }

/// حالة قايمة الأدوية.
class MedicinesState {
  const MedicinesState({
    this.status = MedicinesStatus.loading,
    this.medicines = const <Medicine>[],
    this.error,
  });

  final MedicinesStatus status;
  final List<Medicine> medicines;
  final String? error;

  bool get isLoading => status == MedicinesStatus.loading;
}

/// الـ ViewModel بتاع الأدوية: بيجيب الداتا مرة واحدة، وبعدها الشاشات
/// بتسأله عن الناقص والمتوفر والبحث والأقسام.
class MedicinesCubit extends Cubit<MedicinesState> {
  MedicinesCubit(this._repository) : super(const MedicinesState());

  final MedicineRepository _repository;

  Future<void> load() async {
    emit(const MedicinesState(status: MedicinesStatus.loading));
    try {
      final List<Medicine> medicines = await _repository.loadMedicines();
      emit(MedicinesState(status: MedicinesStatus.ready, medicines: medicines));
    } catch (error) {
      emit(MedicinesState(status: MedicinesStatus.error, error: error.toString()));
    }
  }

  /// الأدوية اللي مش متوفرة.
  List<Medicine> get missing {
    final List<Medicine> result = <Medicine>[];
    for (final Medicine medicine in state.medicines) {
      if (!medicine.isAvailable) {
        result.add(medicine);
      }
    }
    return result;
  }

  /// الأدوية المتوفرة.
  List<Medicine> get available {
    final List<Medicine> result = <Medicine>[];
    for (final Medicine medicine in state.medicines) {
      if (medicine.isAvailable) {
        result.add(medicine);
      }
    }
    return result;
  }

  /// أدوية قسم واحد.
  List<Medicine> byCategory(MedicineCategory category) {
    final List<Medicine> result = <Medicine>[];
    for (final Medicine medicine in state.medicines) {
      if (medicine.category == category) {
        result.add(medicine);
      }
    }
    return result;
  }

  /// بحث بالاسم العربي أو الإنجليزي، مش فارق لغة التطبيق.
  List<Medicine> search(String query) {
    final String text = query.trim().toLowerCase();
    if (text.isEmpty) {
      return state.medicines;
    }
    final List<Medicine> result = <Medicine>[];
    for (final Medicine medicine in state.medicines) {
      final bool inArabic = medicine.nameAr.toLowerCase().contains(text);
      final bool inEnglish = medicine.nameEn.toLowerCase().contains(text);
      if (inArabic || inEnglish) {
        result.add(medicine);
      }
    }
    return result;
  }

  /// دوا واحد بالـ id.
  Medicine? byId(String id) {
    for (final Medicine medicine in state.medicines) {
      if (medicine.id == id) {
        return medicine;
      }
    }
    return null;
  }
}
