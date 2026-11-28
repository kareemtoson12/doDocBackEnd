class DoctorSpecialtyResponseModel {
  final String id;
  final String name;
  final String slug;
  final String iconUrl;
  final String description;
  final int displayOrder;
  final int doctorCount;
  final String createdAt;
  final String updatedAt;

  DoctorSpecialtyResponseModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.iconUrl,
    required this.description,
    required this.displayOrder,
    required this.doctorCount,
    required this.createdAt,
    required this.updatedAt,
  });
  factory DoctorSpecialtyResponseModel.fromJson(Map<String, dynamic> json) =>
      DoctorSpecialtyResponseModel(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        slug: json['slug'] ?? '',
        iconUrl: json['icon_url'] ?? '',
        description: json['description'] ?? '',
        displayOrder: json['display_order'] ?? 0,
        doctorCount: json['doctor_count'] ?? 0,
        createdAt: json['created_at'] ?? '',
        updatedAt: json['updated_at'] ?? '',
      );
}

class DoctorSpecialtyResponse {
  final String status;
  final Data data;
  final Meta meta;

  DoctorSpecialtyResponse({
    required this.status,
    required this.data,
    required this.meta,
  });
  //fromJson
  factory DoctorSpecialtyResponse.fromJson(Map<String, dynamic> json) =>
      DoctorSpecialtyResponse(
        status: json['status'] ?? '',
        data: Data.fromJson(json['data'] ?? {}),
        meta: Meta.fromJson(json['meta'] ?? {}),
      );
}

class Data {
  final List<DoctorSpecialtyResponseModel> specializations;

  Data({required this.specializations});
  //fromJson
  factory Data.fromJson(Map<String, dynamic> json) => Data(
    specializations:
        (json['specializations'] as List<dynamic>?)
            ?.map((e) => DoctorSpecialtyResponseModel.fromJson(e))
            .toList() ??
        [],
  );
}

class Meta {
  final int total;

  Meta({required this.total});
  //fromJson
  factory Meta.fromJson(Map<String, dynamic> json) =>
      Meta(total: json['total'] ?? 0);
}
