class GymModel {
  final String name;
  final double rating;
  final String distance;
  final int points;

  GymModel({
    required this.name,
    required this.rating,
    required this.distance,
    required this.points,
  });

  factory GymModel.fromJson(Map<String, dynamic> json) {
    return GymModel(
      name: json['name'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      distance: json['distance'] ?? '',
      points: json['points'] ?? 0,
    );
  }
}

class SessionModel {
  final String title;
  final String date;
  final String time;
  final String gym;
  final int pointsRequired;

  SessionModel({
    required this.title,
    required this.date,
    required this.time,
    required this.gym,
    required this.pointsRequired,
  });

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      gym: json['gym'] ?? '',
      pointsRequired: json['points_required'] ?? 0,
    );
  }
}

class TrainerModel {
  final String name;
  final String specialization;
  final double rating;

  TrainerModel({
    required this.name,
    required this.specialization,
    required this.rating,
  });

  factory TrainerModel.fromJson(Map<String, dynamic> json) {
    return TrainerModel(
      name: json['name'] ?? '',
      specialization: json['specialization'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class HomeDataModel {
  final String userName;
  final String location;
  final int availablePoints;
  final List<GymModel> featuredGyms;
  final SessionModel upcomingSession;
  final List<TrainerModel> trainers;

  HomeDataModel({
    required this.userName,
    required this.location,
    required this.availablePoints,
    required this.featuredGyms,
    required this.upcomingSession,
    required this.trainers,
  });

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    return HomeDataModel(
      userName: json['user_name'] ?? '',
      location: json['location'] ?? '',
      availablePoints: json['available_points'] ?? 0,
      featuredGyms: (json['featured_gyms'] as List?)
              ?.map((gym) => GymModel.fromJson(gym))
              .toList() ?? [],
      upcomingSession: SessionModel.fromJson(json['upcoming_session'] ?? {}),
      trainers: (json['trainers'] as List?)
              ?.map((trainer) => TrainerModel.fromJson(trainer))
              .toList() ?? [],
    );
  }
}