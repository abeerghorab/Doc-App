/*import 'package:docapp/features/home/ui/widgets/home_banner.dart';
import 'package:docapp/features/home/ui/widgets/home_doctors.dart';
import 'package:docapp/features/home/ui/widgets/home_header.dart';
import 'package:docapp/features/home/ui/widgets/home_specializations.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: Column(
            spacing: 16,
            children: [
              HomeHeader(),
              SizedBox(height: 10),
              HomeBanner(),
              HomeSpecializations(),
              HomeDoctors(),
            ],
          ),
        ),
      ),
    );
  }
}*/
import 'package:docapp/features/home/logic/home_provider.dart';
import 'package:docapp/features/home/ui/widgets/home_banner.dart';
import 'package:docapp/features/home/ui/widgets/home_doctors.dart';
import 'package:docapp/features/home/ui/widgets/home_header.dart';
import 'package:docapp/features/home/ui/widgets/home_specializations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    // ننادي على API بعد ما الـ widget يجهز
    Future.microtask(() {
      final homeProvider = Provider.of<HomeProvider>(context, listen: false);
      homeProvider.getAllSpecializations();
      homeProvider.getAllDoctors();
      homeProvider.getUserProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: Column(
            spacing: 16,
            children: const [
              HomeHeader(),
              SizedBox(height: 10),
              HomeBanner(),
              HomeSpecializations(),
              HomeDoctors(),
            ],
          ),
        ),
      ),
    );
  }
}
