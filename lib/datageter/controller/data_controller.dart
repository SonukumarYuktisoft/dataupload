import 'dart:ui';

import 'package:PanchamMobile/datageter/models/customer_model.dart';
import 'package:PanchamMobile/datageter/views/show_all_data.dart';
import 'package:PanchamMobile/services/api_services.dart';
import 'package:PanchamMobile/utils/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataController extends GetxController {
  final ApiServices _apiServices = ApiServices();
  var isLoading = false.obs;
  var customers = <Customer>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  void fetchData() async {
    try {
      isLoading.value = true;
      final response = await _apiServices.getRequest(
        url:
            'https://backend-production-91e4.up.railway.app/api/customer-analytics/all',
        authToken: false,
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['status'] == 'SUCCESS' && data['payload'] != null) {
          final List<dynamic> content = data['payload']['content'];
          customers.value = content
              .map((json) => Customer.fromJson(json))
              .toList();
          customers.value.sort(
            (a, b) => b.id.compareTo(a.id),
          ); // Show latest (higher id) first
          Get.log('Data fetched successfully: ${customers.length} customers');
        }
      } else {
        Get.log('Failed to fetch data: ${response.statusCode}');
        Get.snackbar(
          "Error",
          "Failed to fetch data",
          backgroundColor: const Color(0xFFDA465C),
          colorText: Get.isDarkMode ? Colors.black : Colors.white,
        );
      }
    } catch (e) {
      Get.log('Error fetching data: $e');
      Get.snackbar("Error", "Error fetching data: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void updateData(Map<String, dynamic> data) async {
    try {
      isLoading.value = true;
      final response = await _apiServices.requestPostForApi(
        url:
            'https://backend-production-91e4.up.railway.app/api/customer-analytics',
        dictParameter: data,
        authToken: false,
      );

      if (response != null) {
        Get.log("Data uploaded successfully: $response");
        Get.snackbar(
          "Success",
          "Data uploaded successfully",
          backgroundColor: AppColor.success,
        );
        // Refresh the list after successful upload
        fetchData();
        // Navigate to the ShowAllData screen (use your route name or widget)
        // Replace '/showAllData' with your actual route name if different.
        Future.microtask(() => Get.offAll(() =>  ShowAllData()));
      } else {
        Get.log("Failed to upload data");
        Get.snackbar("Error", "Failed to upload data");
      }
    } catch (e) {
      Get.log("Error: $e");
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
