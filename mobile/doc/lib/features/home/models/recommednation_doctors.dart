class RecommendationDoctorsResponse {
  final String status;
  final Data data;

  RecommendationDoctorsResponse({required this.status, required this.data});

  factory RecommendationDoctorsResponse.fromJson(Map<String, dynamic> json) {
    return RecommendationDoctorsResponse(
      status: json['status'] as String,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {'status': status, 'data': data.toJson()};
}

class Data {
  final List<RecommendedDoctor> recommendedDoctors;

  Data({required this.recommendedDoctors});

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      recommendedDoctors: (json['recommended_doctors'] as List<dynamic>)
          .map((x) => RecommendedDoctor.fromJson(x as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'recommended_doctors': recommendedDoctors.map((x) => x.toJson()).toList(),
  };
}

class RecommendedDoctor {
  final String id;
  final String name;
  final String hospitalName;
  final double rating;
  final int reviewCount;
  final String profileImageUrl;
  final bool isAvailable;
  final Specialization specialization;

  RecommendedDoctor({
    required this.id,
    required this.name,
    required this.hospitalName,
    required this.rating,
    required this.reviewCount,
    required this.profileImageUrl,
    required this.isAvailable,
    required this.specialization,
  });

  factory RecommendedDoctor.fromJson(Map<String, dynamic> json) {
    return RecommendedDoctor(
      id: json['id'] as String,
      name: json['name'] as String,
      hospitalName: json['hospital_name'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: (json['review_count'] as num).toInt(),
      profileImageUrl: json['profile_image_url'] as String,
      isAvailable: json['is_available'] as bool,
      specialization: Specialization.fromJson(
        json['specialization'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'hospital_name': hospitalName,
    'rating': rating,
    'review_count': reviewCount,
    'profile_image_url': profileImageUrl,
    'is_available': isAvailable,
    'specialization': specialization.toJson(),
  };
}

class Specialization {
  final String id;
  final String name;
  final String slug;

  Specialization({required this.id, required this.name, required this.slug});

  factory Specialization.fromJson(Map<String, dynamic> json) {
    return Specialization(
      id: json['id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'slug': slug};
}
