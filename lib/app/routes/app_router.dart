import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tinh_app/app/features/home/cubit/home_cubit.dart';
import 'package:tinh_app/app/features/home/page/home_page.dart';
import 'package:tinh_app/app/features/welcome/cubit/welcome_cubit.dart';
import 'package:tinh_app/app/features/welcome/page/welcome_page.dart';
import 'package:tinh_app/app/routes/app_routes.dart';

class AppRouter {
  AppRouter._();

  static final router = GoRouter(
    initialLocation: AppRoutes.welcome,
    routes: [
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => BlocProvider(
          create: (_) => WelcomeCubit(),
          child: const WelcomePage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => BlocProvider(
          create: (_) => HomeCubit()..load(),
          child: const HomePage(),
        ),
      ),
    ],
  );
}
