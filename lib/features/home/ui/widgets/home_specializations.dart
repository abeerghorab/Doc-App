/*import 'package:docapp/core/style/app_colors.dart';
import 'package:docapp/features/home/logic/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSpecializations extends StatelessWidget {
  const HomeSpecializations({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, value, child) {
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Doctor Speciality',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text100Color,
                    ),
                  ),
                ),
                TextButton(onPressed: () {}, child: Text('See All')),
              ],
            ),
            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => Column(
                  mainAxisSize: MainAxisSize.min, // مهم عشان يمنع التمدد
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: const Color(0xffF4F8FF),
                      child: Icon(
                        Icons.category,
                        color: Colors.black,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 10), // مسافة بين الأيقونة والنص
                    Text(
                      value.specializations[index].name,
                      overflow: TextOverflow
                          .ellipsis, // يمنع النص الطويل من عمل overflow
                    ),
                  ],
                ),
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemCount: value.specializations.length,
              ),
            ),
          ],
        );
      },
    );
  }
}*/
import 'package:docapp/core/style/app_colors.dart';
import 'package:docapp/features/home/logic/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSpecializations extends StatelessWidget {
  const HomeSpecializations({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, value, child) {
        if (value.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (value.specializations.isEmpty) {
          return const Center(child: Text("No Specializations Found"));
        }

        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Doctor Speciality',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.text100Color,
                    ),
                  ),
                ),
                TextButton(onPressed: () {}, child: const Text('See All')),
              ],
            ),
            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final specialization = value.specializations[index];
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: const Color(0xffF4F8FF),
                        backgroundImage: specialization.image != null
                            ? NetworkImage(specialization.image!)
                            : null,
                        child: specialization.image == null
                            ? const Icon(
                                Icons.category,
                                color: Colors.black,
                                size: 30,
                              )
                            : null,
                      ),

                      const SizedBox(height: 10),
                      Text(
                        specialization.name,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: 16),
                itemCount: value.specializations.length,
              ),
            ),
          ],
        );
      },
    );
  }
}
