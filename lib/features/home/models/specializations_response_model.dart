/*class SpecializationsResponseModel {
  final bool status;
  final List<SpecializationModel> specializations;

  SpecializationsResponseModel({
    required this.status,
    required this.specializations,
  });
  factory SpecializationsResponseModel.fromJson(Map<String, dynamic> json) =>
      SpecializationsResponseModel(
        status: json['status'],
        specializations: (json['data'] as List)
            .map((e) => SpecializationModel.fromJson(e))
            .toList(),
      );
}

class SpecializationModel {
  final int id;
  final String name;

  SpecializationModel({required this.id, required this.name});

  factory SpecializationModel.fromJson(Map<String, dynamic> json) =>
      SpecializationModel(id: json['id'], name: json['name']);
}*/
/*class SpecializationsResponseModel {
  final bool status;
  final List<SpecializationModel> specializations;

  SpecializationsResponseModel({
    required this.status,
    required this.specializations,
  });

  factory SpecializationsResponseModel.fromJson(Map<String, dynamic> json) =>
      SpecializationsResponseModel(
        status: json['status'] ?? false,
        specializations: (json['data'] as List<dynamic>)
            .map((e) => SpecializationModel.fromJson(e))
            .toList(),
      );
}

class SpecializationModel {
  final int id;
  final String name;
  final String? image; // ✅ أضفنا image

  SpecializationModel({required this.id, required this.name, this.image});

  factory SpecializationModel.fromJson(Map<String, dynamic> json) {
    return SpecializationModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString(), // ✅ بنقرأ الصورة لو موجودة
    );
  }
}*/
class SpecializationsResponseModel {
  final bool status;
  final List<SpecializationModel> specializations;

  SpecializationsResponseModel({
    required this.status,
    required this.specializations,
  });

  factory SpecializationsResponseModel.fromJson(Map<String, dynamic> json) =>
      SpecializationsResponseModel(
        status: json['status'],
        specializations: (json['data'] as List)
            .map((e) => SpecializationModel.fromJson(e))
            .toList(),
      );
}

class SpecializationModel {
  final int id;
  final String name;
  final String? image;

  SpecializationModel({required this.id, required this.name, this.image});

  factory SpecializationModel.fromJson(Map<String, dynamic> json) =>
      SpecializationModel(
        id: json['id'],
        name: json['name'],
        image: json['image'], // لازم يكون موجود في الـ API
      );
}
