/// الدوا الواحد جوه التطبيق.
///
/// الاسم والوصف موجودين بالعربي والإنجليزي، والشاشة بتختار النسخة اللي
/// تناسب اللغة الحالية عن طريق [name] و [description].
class Medicine {
  const Medicine({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.strength,
    required this.price,
    required this.isAvailable,
    required this.category,
    required this.descriptionAr,
    required this.descriptionEn,
  });

  final String id;
  final String nameAr;
  final String nameEn;
  final String strength;
  final double price;
  final bool isAvailable;
  final MedicineCategory category;
  final String descriptionAr;
  final String descriptionEn;

  /// اسم الدوا باللغة الحالية.
  String name(bool isArabic) {
    if (isArabic) {
      return nameAr;
    } else {
      return nameEn;
    }
  }

  /// وصف الدوا باللغة الحالية.
  String description(bool isArabic) {
    if (isArabic) {
      return descriptionAr;
    } else {
      return descriptionEn;
    }
  }

  /// مفتاح القسم، بنستخدمه في النصوص المترجمة.
  String get categoryKey => category.name;

  Medicine copyWith({
    String? id,
    String? nameAr,
    String? nameEn,
    String? strength,
    double? price,
    bool? isAvailable,
    MedicineCategory? category,
    String? descriptionAr,
    String? descriptionEn,
  }) {
    return Medicine(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      strength: strength ?? this.strength,
      price: price ?? this.price,
      isAvailable: isAvailable ?? this.isAvailable,
      category: category ?? this.category,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
    );
  }

  /// بنقرا الدوا من Firestore.
  factory Medicine.fromMap(String id, Map<String, dynamic> data) {
    return Medicine(
      id: id,
      nameAr: (data['nameAr'] ?? data['name'] ?? '') as String,
      nameEn: (data['nameEn'] ?? data['name'] ?? '') as String,
      strength: (data['strength'] ?? '') as String,
      price: (data['price'] as num?)?.toDouble() ?? 0,
      isAvailable: (data['isAvailable'] as bool?) ?? false,
      category: medicineCategoryFromKey(data['category'] as String?),
      descriptionAr: (data['descriptionAr'] ?? data['description'] ?? '') as String,
      descriptionEn: (data['descriptionEn'] ?? data['description'] ?? '') as String,
    );
  }

  /// بنكتب الدوا في Firestore.
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nameAr': nameAr,
      'nameEn': nameEn,
      'strength': strength,
      'price': price,
      'isAvailable': isAvailable,
      'category': category.name,
      'descriptionAr': descriptionAr,
      'descriptionEn': descriptionEn,
    };
  }
}

/// أقسام الصيدلية الأربعة اللي في شاشة الرئيسية.
enum MedicineCategory { medicines, vitamins, chronic, care }

/// بنحوّل نص من Firestore لقسم.
MedicineCategory medicineCategoryFromKey(String? key) {
  switch (key) {
    case 'vitamins':
      return MedicineCategory.vitamins;
    case 'chronic':
      return MedicineCategory.chronic;
    case 'care':
      return MedicineCategory.care;
    case 'medicines':
      return MedicineCategory.medicines;
    default:
      return MedicineCategory.medicines;
  }
}
