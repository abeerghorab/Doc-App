import 'package:docapp/core/local_storage/shared_prefereneces_helper.dart';
import 'package:docapp/core/networking/api_constants.dart';
import 'package:docapp/core/networking/dio_factory.dart';
import 'package:docapp/features/doctor_details/models/store_appointment_request_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class DoctorDetailsProvider extends ChangeNotifier {
  final timeController = TextEditingController();
  final notesController = TextEditingController();

  void storeAppointment(int doctorId, BuildContext context) async {
    try {
      final token = SharedPreferenecesHelper.getString('token');
      final body = StoreAppointmentRequestModel(
        doctorid: doctorId,
        startTime: timeController.text,
        notes: notesController.text,
      );
      await DioFactory.postData(
        ApiConstants.storeAppointment,
        data: body.toJson(),
        token: token,
      );
      Fluttertoast.showToast(msg: 'Appointment Created Successfully');
      Navigator.pop(context);
    } catch (e) {
      Fluttertoast.showToast(msg: 'Failed to create an appointment');
    }
  }
}
