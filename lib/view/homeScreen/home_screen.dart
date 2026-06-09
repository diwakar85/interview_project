import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/bloc/home_controller.dart';
import 'package:interview/widget/featured_gyms.dart';
import 'package:interview/widget/header_section.dart';
import 'package:interview/widget/points_card.dart';
import 'package:interview/widget/promoBanner.dart';
import 'package:interview/widget/quick_access_grid.dart';
import 'package:interview/widget/search_section.dart';
import 'package:interview/widget/trainers_list.dart';
import 'package:interview/widget/upcoming_session.dart'; 


class FitFareHomeScreen extends StatelessWidget {
  const FitFareHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) => HomeBloc()..add(FetchHomeDataEvent()),
      child: const Scaffold(
        backgroundColor: Color(0xFF121212),
        body: SafeArea(child: HomeViewBody()),
      ),
    );
  }
}

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoadingState) {
          return const Center(child: CircularProgressIndicator(color: Colors.cyan));
        }
        if (state is HomeErrorState) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.refresh, color: Colors.redAccent, size: 40),
                const SizedBox(height: 8),
                Text("Error: ${state.errorMessage}", style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => context.read<HomeBloc>().add(FetchHomeDataEvent()),
                  child: const Text("Retry"),
                )
              ],
            ),
          );
        }
        if (state is HomeEmptyState) {
          return const Center(child: Text("No health insights available right now.", style: TextStyle(color: Colors.grey)));
        }
        if (state is HomeLoadedState) {
          final data = state.homeData; // Strict Type Safety
          return RefreshIndicator(
            color: Colors.cyan,
            onRefresh: () async => context.read<HomeBloc>().add(FetchHomeDataEvent()),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeaderSection(name: data.userName, location: data.location),
                  const SizedBox(height: 16),
                  const SearchSection(),
                  const SizedBox(height: 16),
                  PointsCard(points: data.availablePoints),
                  const SizedBox(height: 24),
                  const QuickAccessGrid(),
                  const SizedBox(height: 24),
                  FeaturedGyms(gyms: data.featuredGyms),
                  const SizedBox(height: 24),
                  UpcomingSession(session: data.upcomingSession),
                  const SizedBox(height: 24),
                  TrainersList(trainers: data.trainers),
                  const SizedBox(height: 24),
                  const PromoBanner(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}