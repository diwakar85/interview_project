import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:interview/model/home_models.dart';
import 'package:interview/services/location_service.dart';


// Expanded Mock Data Source with 5 Gyms and 5 Trainers
const Map<String, dynamic> fitFareMockData = {
  "user_name": "Alex",
  "available_points": 1250,
  "featured_gyms": [
    {"name": "PowerHouse Gym", "rating": 4.8, "distance": "1.3 km", "points": 250},
    {"name": "Flex Fitness Club", "rating": 4.5, "distance": "2.8 km", "points": 200},
    {"name": "Gold's Gym Elite", "rating": 4.9, "distance": "3.5 km", "points": 400},
    {"name": "Iron Paradise", "rating": 4.7, "distance": "0.8 km", "points": 300},
    {"name": "Anytime Fitness", "rating": 4.3, "distance": "4.2 km", "points": 150}
  ],
  "upcoming_session": {
    "title": "Yoga Flow Class",
    "date": "Tomorrow, Oct 15",
    "time": "8:00 AM",
    "gym": "The Yoga Studio",
    "points_required": 350
  },
  "trainers": [
    {"name": "John Doe", "specialization": "Weight Training", "rating": 4.9},
    {"name": "Sarah Lee", "specialization": "Pilates & Core", "rating": 4.7},
    {"name": "Mike Tyson", "specialization": "Boxing & HIIT", "rating": 5.0},
    {"name": "Emma Watson", "specialization": "Zumba & Cardio", "rating": 4.6},
    {"name": "David Beckham", "specialization": "Athletic Agility", "rating": 4.8}
  ]
};

@immutable
abstract class HomeEvent {}
class FetchHomeDataEvent extends HomeEvent {}

@immutable
abstract class HomeState {}
class HomeLoadingState extends HomeState {}
class HomeEmptyState extends HomeState {}
class HomeLoadedState extends HomeState {
  final HomeDataModel homeData;
  HomeLoadedState({required this.homeData});
}
class HomeErrorState extends HomeState {
  final String errorMessage;
  HomeErrorState({required this.errorMessage});
}

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final LocationService _locationService = LocationService();

  HomeBloc() : super(HomeLoadingState()) {
    on<FetchHomeDataEvent>((event, emit) async {
      emit(HomeLoadingState());
      try {
        // Step A: Pehle latitude aur longitude coordinates liye
        Position position = await _locationService.getCurrentLiveLocation();
        
        // Step B: Un coordinates se exact area aur city ka naam nikala
        String exactLiveLocation = await _locationService.getExactAddressFromCoords(position);

        await Future.delayed(const Duration(milliseconds: 500));
        
        if (fitFareMockData.isEmpty) {
          emit(HomeEmptyState());
        } else {
          final modelData = HomeDataModel(
            userName: fitFareMockData["user_name"] ?? "User",
            location: exactLiveLocation, // <--- AB YAHAN EXACT NAAM CHALA GAYA (e.g. "Adajan, Surat")
            availablePoints: fitFareMockData["available_points"] ?? 0,
            featuredGyms: (fitFareMockData['featured_gyms'] as List?)
                    ?.map((gym) => GymModel.fromJson(gym))
                    .toList() ?? [],
            upcomingSession: SessionModel.fromJson(fitFareMockData['upcoming_session'] ?? {}),
            trainers: (fitFareMockData['trainers'] as List?)
                    ?.map((trainer) => TrainerModel.fromJson(trainer))
                    .toList() ?? [],
          );
          
          emit(HomeLoadedState(homeData: modelData));
        }
      } catch (e) {
        emit(HomeErrorState(errorMessage: e.toString()));
      }
    });
  }
}