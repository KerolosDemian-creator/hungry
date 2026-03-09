import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry/constants.dart';
import 'package:hungry/features/product_details/presentation/manager/slider_cubit/slider_cubit.dart';
import 'package:hungry/features/product_details/presentation/manager/slider_cubit/slider_states.dart';

class CustomSlider extends StatelessWidget {
  const CustomSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SliderCubit, SliderStates>(
      builder: (context, state) {
        return SizedBox(
          child: Slider(
            max: 1,
            min: 0,
            value: state is SliderUpdatedState ? state.value : 0.5,
            onChanged: (v) {
              context.read<SliderCubit>().getSliderValue(v);
            },
            inactiveColor: Colors.grey,
            activeColor: kPrimaryColor,
          ),
        );
      },
    );
  }
}
