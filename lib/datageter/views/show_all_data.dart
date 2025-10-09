// Main List Screen
import 'package:PanchamMobile/datageter/controller/data_controller.dart';
import 'package:PanchamMobile/datageter/views/upload_data.dart';
import 'package:PanchamMobile/datageter/views/widgets/customer_card.dart';
import 'package:PanchamMobile/utils/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ShowAllData extends StatelessWidget {
  const ShowAllData({super.key});

  @override
  Widget build(BuildContext context) {
    DataController dataController = Get.put(DataController());

    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        toolbarHeight: kToolbarHeight + 20,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundImage: AssetImage('assets/images/profile.jpg'),
              // backgroundColor: AppColor.white,
              // child: Icon(Icons.person, size: 40, color: AppColor.primary),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  child: const Text(
                    ' Hi Tannu!',
                    style: TextStyle(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
                FittedBox(
                  child: Text(
                    'Welcome to YuktiSoft',
                    style: TextStyle(
                      color: AppColor.textPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        // actions: [
        //   Container(
        //     margin: const EdgeInsets.only(right: 16),
        //     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        //     decoration: BoxDecoration(
        //       gradient: LinearGradient(
        //         colors: [
        //           AppColor.primary.withOpacity(0.1),
        //           AppColor.primary.withOpacity(0.05),
        //         ],
        //         begin: Alignment.topLeft,
        //         end: Alignment.bottomRight,
        //       ),
        //       borderRadius: BorderRadius.circular(25),
        //       border: Border.all(
        //         color: AppColor.primary.withOpacity(0.2),
        //         width: 1,
        //       ),
        //     ),
        //     child: Row(
        //       mainAxisSize: MainAxisSize.min,
        //       children: [
        //         Container(
        //           width: 32,
        //           height: 32,
        //           decoration: BoxDecoration(
        //             gradient: const LinearGradient(
        //               colors: [AppColor.primary, AppColor.primaryForGround],
        //               begin: Alignment.topLeft,
        //               end: Alignment.bottomRight,
        //             ),
        //             borderRadius: BorderRadius.circular(16),
        //             boxShadow: [
        //               BoxShadow(
        //                 color: AppColor.primary.withOpacity(0.3),
        //                 blurRadius: 8,
        //                 offset: const Offset(0, 2),
        //               ),
        //             ],
        //           ),
        //           child: const Center(
        //             child: Text(
        //               'S',
        //               style: TextStyle(
        //                 color: AppColor.white,
        //                 fontSize: 16,
        //                 fontWeight: FontWeight.bold,
        //               ),
        //             ),
        //           ),
        //         ),
        //         const SizedBox(width: 10),
        //         Column(
        //           mainAxisAlignment: MainAxisAlignment.center,
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             Text(
        //               'Welcome',
        //               style: TextStyle(
        //                 color: AppColor.textSecondary,
        //                 fontSize: 10,
        //                 fontWeight: FontWeight.w500,
        //               ),
        //             ),
        //             const Text(
        //               'Sonu',
        //               style: TextStyle(
        //                 color: AppColor.textPrimary,
        //                 fontSize: 14,
        //                 fontWeight: FontWeight.bold,
        //               ),
        //             ),
        //           ],
        //         ),
        //         const SizedBox(width: 8),
        //         // Icon(
        //         //   Icons.keyboard_arrow_down_rounded,
        //         //   color: AppColor.textSecondary,
        //         //   size: 20,
        //         // ),
        //       ],
        //     ),
        //   ),
        // ],
        backgroundColor: AppColor.white,
        elevation: 0,
        shadowColor: Colors.black.withOpacity(0.1),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColor.border.withOpacity(0.3),
                  AppColor.border,
                  AppColor.border.withOpacity(0.3),
                ],
              ),
            ),
            height: 1,
          ),
        ),
      ),
      body: Obx(() {
        if (dataController.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColor.primary),
          );
        }

        if (dataController.customers.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.inbox_outlined,
                  size: 80,
                  color: AppColor.textSecondary.withOpacity(0.5),
                ),
                const SizedBox(height: 16),
                Text(
                  'No customers found',
                  style: TextStyle(color: AppColor.textSecondary, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            dataController.fetchData();
          },
          color: AppColor.primary,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Customer Analytics',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColor.textPrimary,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: dataController.customers.length,
                  itemBuilder: (context, index) {
                    final customer = dataController.customers[index];
                    return CustomerCard(customer: customer);
                  },
                ),
              ),
            ],
          ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => UploadData());
        },
        backgroundColor: AppColor.primary,
        child: const Icon(Icons.add, color: AppColor.white),
      ),
    );
  }
}
