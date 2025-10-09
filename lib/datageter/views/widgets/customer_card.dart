import 'package:PanchamMobile/datageter/models/customer_model.dart';
import 'package:PanchamMobile/datageter/views/widgets/customer_detail_screen.dart';
import 'package:PanchamMobile/utils/constants/app_color.dart';
import 'package:PanchamMobile/utils/helper/app_helper.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerCard extends StatelessWidget {
  final Customer customer;

  const CustomerCard({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => CustomerDetailScreen(customer: customer));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColor.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?u=1${customer.id}}',
                ),
              ),
              // Container(
              //   width: 50,
              //   height: 50,
              //   decoration: BoxDecoration(
              //     color: AppColor.primary.withOpacity(0.1),
              //     borderRadius: BorderRadius.circular(25),
              //   ),
              //   child: Center(
              //     child: Text(
              //       customer.customerName.isNotEmpty
              //           ? customer.customerName[0].toUpperCase()
              //           : '?',
              //       style: const TextStyle(
              //         color: AppColor.primary,
              //         fontSize: 20,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ),
              // ),
              const SizedBox(width: 12),
              // Customer Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      customer.customerName,
                      style: const TextStyle(
                        color: AppColor.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 14,
                          color: AppColor.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          customer.customerPhone,
                          style: const TextStyle(
                            color: AppColor.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 14,
                          color: AppColor.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            customer.customerVillage,
                            style: const TextStyle(
                              color: AppColor.textSecondary,
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  // launchUrl(Uri.parse('tel:${customer.customerPhone}'));
                  AppHelper.callPhone(customer.customerPhone);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  foregroundColor: AppColor.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                icon: const FaIcon(FontAwesomeIcons.phone),
              ),

              SizedBox(width: 8),
              IconButton(
                onPressed: () async {
                  AppHelper.openWhatsApp(customer.customerPhone);
                  // final uri = Uri.parse(
                  //   'https://wa.me/${customer.customerPhone}',
                  // );
                  // if (await canLaunchUrl(uri)) {
                  //   await launchUrl(uri);
                  // } else {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     const SnackBar(content: Text('Could not open WhatsApp')),
                  //   );
                  // }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  foregroundColor: AppColor.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                icon: const FaIcon(FontAwesomeIcons.whatsapp),
              ),
              // View Button
              // ElevatedButton(
              //   onPressed: () {
              //     Get.to(() => CustomerDetailScreen(customer: customer));
              //   },
              //   style: ElevatedButton.styleFrom(
              //     backgroundColor: AppColor.primary,
              //     foregroundColor: AppColor.white,
              //     padding: const EdgeInsets.symmetric(
              //       horizontal: 16,
              //       vertical: 8,
              //     ),
              //     shape: RoundedRectangleBorder(
              //       borderRadius: BorderRadius.circular(8),
              //     ),
              //     elevation: 0,
              //   ),
              //   child: const Text('View'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
