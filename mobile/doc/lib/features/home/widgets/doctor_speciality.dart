import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:doc/features/home/cubit/home_cubit.dart';
import 'package:doc/features/home/cubit/home_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DoctorSpeciality extends StatelessWidget {
  const DoctorSpeciality({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Doctor Speciality', style: StyelsManager.bold25Black),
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
        SizedBox(
          height: 160,
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeErrorState) {
                return Center(child: Text('Error${state.errormessage}'));
              }
              if (state is HomeLoadingState) {
                return Center(child: CircularProgressIndicator());
              }
              if (state is HomeSucessSpecialityState) {
                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 45,
                            backgroundImage: NetworkImage(
                              state.specialityModel[index].iconUrl,
                            ),
                          ),
                          Text(state.specialityModel[index].name),
                        ],
                      ),
                    );
                  },
                );
              } else {
                return SizedBox.shrink();
              }
            },
          ),
        ),
      ],
    );
  }
}
