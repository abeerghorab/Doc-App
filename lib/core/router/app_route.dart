import 'package:docapp/core/router/routes.dart';
import 'package:docapp/features/appointments/logic/appointments_provider.dart';
import 'package:docapp/features/appointments/ui/appointments_screen.dart';
import 'package:docapp/features/doctor_details/logic/doctor_details_provider.dart';
import 'package:docapp/features/doctor_details/ui/doctor_details_screen.dart';
import 'package:docapp/features/doctors/ui/doctors_screen.dart';
import 'package:docapp/features/home/logic/home_provider.dart';
import 'package:docapp/features/home/models/doctors_response_model.dart';
import 'package:docapp/features/home/ui/home_screen.dart';
import 'package:docapp/features/login/logic/login_provider.dart';
import 'package:docapp/features/login/ui/login_screen.dart';
import 'package:docapp/features/on_boarding/ui/on_boarding_screen.dart';
import 'package:docapp/features/profile/ui/profile_screen.dart';
import 'package:docapp/features/register/logic/register_provider.dart';
import 'package:docapp/features/register/ui/register_screen.dart';
import 'package:docapp/features/splash/ui/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppRoute {
  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splash:
        return MaterialPageRoute(builder: (context) => SplashScreen());
      case Routes.onBoarding:
        return MaterialPageRoute(builder: (context) => OnBoardingScreen());
      case Routes.login:
        return MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (context) => LoginProvider(),
            child: LoginScreen(),
          ),
        );
      case Routes.register:
        return MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (context) => RegisterProvider(),
            child: RegisterScreen(),
          ),
        );
      case Routes.home:
        return MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (context) => HomeProvider()
              ..getAllSpecializations()
              ..getAllDoctors()
              ..getUserProfile(),
            child: HomeScreen(),
          ),
        );

      case Routes.doctors:
        var args = settings.arguments as List<DoctorModel>;
        return MaterialPageRoute(
          builder: (context) => DoctorsScreen(doctors: args),
        );
      case Routes.doctorDetails:
        var args = settings.arguments as DoctorModel;
        return MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (context) => DoctorDetailsProvider(),
            child: DoctorDetailsScreen(doctor: args),
          ),
        );
      case Routes.profile:
        return MaterialPageRoute(builder: (context) => ProfileScreen());
      case Routes.appointments:
        return MaterialPageRoute(
          builder: (context) => ChangeNotifierProvider(
            create: (context) => AppointmentsProvider()..getAppointments(),
            child: AppointmentsScreen(),
          ),
        );
      default:
        return MaterialPageRoute(builder: (context) => Container());
    }
  }
}
