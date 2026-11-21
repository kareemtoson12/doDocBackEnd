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
