import 'package:bookia_store/core/routes/routes.dart';
import 'package:bookia_store/feature/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:bookia_store/feature/auth/presentation/pages/login_page.dart';
import 'package:bookia_store/feature/auth/presentation/pages/register_page.dart';
import 'package:bookia_store/feature/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia_store/feature/cart/presentation/page/cart_page.dart';
import 'package:bookia_store/feature/details/presentation/page/details_screen.dart';
import 'package:bookia_store/feature/home/data/model/best_seller_model/product.dart';
import 'package:bookia_store/feature/main/main_App_screen.dart';
import 'package:bookia_store/feature/splash/cubit/splash_cubit.dart';
import 'package:bookia_store/feature/splash/page/splash.dart';
import 'package:bookia_store/feature/welcome/welcome.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final routes = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => BlocProvider(
          create: (context) => SplashCubit()..getInitUser(),
          child: const Splash(),
        ),
      ),
      GoRoute(
        path: Routes.welcome,
        builder: (context, state) => const Welcome(),
      ),
      GoRoute(
        path: Routes.main,
        builder: (context, state) => const MainAppScreen(),
      ),
      GoRoute(
        path: Routes.details,
        builder: (context, state) =>
            DetailsScreen(product: state.extra as Product),
      ),
      
      GoRoute(
        path: Routes.login,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: const LoginPage(),
        ),
      ),
      GoRoute(
        path: Routes.register,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: const RegisterPage(),
        ),
      ),
    ],
  );
}
