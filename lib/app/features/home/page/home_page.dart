import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tinh_app/app/features/home/cubit/home_cubit.dart';
import 'package:tinh_app/app/features/home/cubit/home_state.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Home Page'),
              Text('Is Loading: ${state.isLoading}'),
              if (state.error != null)
                Text('Error: ${state.error}')
              else if (state.isLoading)
                const CircularProgressIndicator()
              else
                const Text('Data Loaded Successfully'),
              // TextButton(
              //   onPressed: () {
              //     context.read<HomeCubit>().load();
              //   },
              //   child: const Text('Set Loading State'),
              // ),
              // TextButton(
              //   onPressed: () {
              //     context.read<HomeCubit>().close();
              //   },
              //   child: const Text('Set Not Loading State'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
