import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:tourist_app/features/ai_assistant/view/screens/trip_preview_screen.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_planner/trip_destination_field.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_planner/trip_date_field.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_planner/traveler_count_selector.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_planner/budget_selector.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_planner/interests_selector.dart';
import 'package:tourist_app/features/ai_assistant/view/widgets/trip_planner/generate_trip_button.dart';

import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_cubit.dart';
import 'package:tourist_app/features/ai_assistant/view_model/cubit/ai_state.dart';

class AiTripPlannerScreen extends StatefulWidget {
  const AiTripPlannerScreen({super.key});

  @override
  State<AiTripPlannerScreen> createState() => _AiTripPlannerScreenState();
}

class _AiTripPlannerScreenState extends State<AiTripPlannerScreen> {
  final _destinationController = TextEditingController();

  DateTime _selectedDate = DateUtils.dateOnly(DateTime.now());
  int _travelerCount = 2;
  String _selectedBudget = 'Comfort';
  List<String> _selectedInterests = [];

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  void _generateTrip() {
    final destination = _destinationController.text.trim();

    if (destination.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your destination'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    context.read<AiCubit>().generateTrip(
      destination: destination,
      travelDate: _selectedDate,
      travelerCount: _travelerCount,
      budgetTier: _selectedBudget,
      interests: _selectedInterests,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<AiCubit, AiState>(
      listenWhen: (previous, current) {
        return previous.generatedItinerary != current.generatedItinerary ||
            previous.errorMessage != current.errorMessage;
      },
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                behavior: SnackBarBehavior.floating,
              ),
            );
          return;
        }
        if (state.generatedItinerary != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<AiCubit>(),
                child: const TripPreviewScreen(),
              ),
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: colors.surface,
          appBar: AppBar(
            backgroundColor: colors.surface,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_rounded),
            ),
            title: const Text(
              'Plan your trip',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            centerTitle: false,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PlannerIntro(colors: colors),
                  SizedBox(height: 28.h),

                  TripDestinationField(controller: _destinationController),
                  SizedBox(height: 24.h),

                  TripDateField(
                    selectedDate: _selectedDate,
                    onDateSelected: (date) {
                      setState(() => _selectedDate = date);
                    },
                  ),
                  SizedBox(height: 24.h),

                  TravelerCountSelector(
                    count: _travelerCount,
                    onChanged: (count) {
                      setState(() => _travelerCount = count);
                    },
                  ),
                  SizedBox(height: 24.h),

                  BudgetSelector(
                    selectedBudget: _selectedBudget,
                    onChanged: (budget) {
                      setState(() => _selectedBudget = budget);
                    },
                  ),
                  SizedBox(height: 24.h),

                  InterestsSelector(
                    selectedInterests: _selectedInterests,
                    onChanged: (interests) {
                      setState(() => _selectedInterests = interests);
                    },
                  ),
                  SizedBox(height: 30.h),

                  GenerateTripButton(
                    isLoading: state.isGeneratingTrip,
                    onPressed: _generateTrip,
                  ),
                  SizedBox(height: 12.h),

                  Center(
                    child: Text(
                      'Your AI-powered itinerary will be ready in moments',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PlannerIntro extends StatelessWidget {
  final ColorScheme colors;

  const _PlannerIntro({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colors.primary, colors.primary.withValues(alpha: 0.78)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(11.r),
            decoration: BoxDecoration(
              color: colors.onPrimary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Icon(
              Icons.auto_awesome,
              color: colors.onPrimary,
              size: 25.r,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'Your next adventure starts here',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 7.h),
          Text(
            'Tell us what you love, and let AI create a trip that matches your style.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.onPrimary.withValues(alpha: 0.88),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
