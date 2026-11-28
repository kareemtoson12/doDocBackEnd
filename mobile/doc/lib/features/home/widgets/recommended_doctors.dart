import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:doc/features/home/cubit/home_cubit.dart';
import 'package:doc/features/home/cubit/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RecommendedDoctors extends StatelessWidget {
  const RecommendedDoctors({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recommended Doctors', style: StyelsManager.bold25Black),
              SizedBox(width: 20),
              TextButton(
                onPressed: () {},
                child: Text(
                  'See All',
                  style: StyelsManager.blue30Bold.copyWith(fontSize: 18),
                ),
              ),
            ],
          ),

          BlocBuilder<HomeCubit, HomeState>(
            buildWhen: (previous, current) {
              return current is HomeSucessRecommendedDoctorState ||
                  current is HomeLoadingState ||
                  current is HomeErrorState;
            },
            builder: (context, state) {
              if (state is HomeSucessRecommendedDoctorState) {
                return Expanded(
                  child: ListView.builder(
                    itemCount: state.doctorModel.length,
                    itemBuilder: (context, index) {
                      final doctor = state.doctorModel[index];

                      return Padding(
                        padding: EdgeInsetsGeometry.all(10),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(10),
                              child: Image.network(
                                doctor.profileImageUrl,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 10),
                            Column(
                              children: [
                                Text(
                                  doctor.name,
                                  style: StyelsManager.bold25Black,
                                ),
                                Text(
                                  doctor.specialization.name,
                                  style: StyelsManager.grey17W400,
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.star, color: Colors.amber),
                                    Text(doctor.rating.toString()),
                                    Text(" (${doctor.reviewCount} reviews)"),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              } else if (state is HomeErrorState) {
                return Text(state.errormessage);
              } else if (state is HomeLoadingState) {
                return CircularProgressIndicator();
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
