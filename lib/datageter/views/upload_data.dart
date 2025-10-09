import 'package:PanchamMobile/utils/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/data_controller.dart';

class UploadData extends StatelessWidget {
  UploadData({super.key});

  final DataController dataController = Get.put(DataController());

  // Customer Details Controllers
  final TextEditingController customerNameController = TextEditingController();
  final TextEditingController customerPhoneController = TextEditingController();
  final TextEditingController customerVillageController =
      TextEditingController();
  final TextEditingController saleDateController = TextEditingController();

  // Item Details Controllers
  final TextEditingController companyController = TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController itemCategoryController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController unitPriceController = TextEditingController();
  final TextEditingController imeiController = TextEditingController();
  final TextEditingController colorController = TextEditingController();
  final TextEditingController ramController = TextEditingController();
  final TextEditingController romController = TextEditingController();

  final RxBool showSoldItems = false.obs;

  // Form key for validation
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        title: Text(
          "Upload Customer Data",
          style: TextStyle(fontWeight: FontWeight.w600, letterSpacing: 0.5),
        ),
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Obx(
          () => dataController.isLoading.value
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primary,
                    strokeWidth: 3,
                  ),
                )
              : Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Section 1: Customer Details
                        _buildSectionCard(
                          title: "Customer Details",
                          icon: Icons.person_outline_rounded,
                          iconColor: AppColor.primary,
                          children: [
                            _buildTextFormField(
                              controller: customerNameController,
                              label: "Customer Name",
                              icon: Icons.person_outline,
                              required: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter customer name';
                                }
                                if (value.length < 3) {
                                  return 'Name must be at least 3 characters';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),
                            _buildTextFormField(
                              controller: customerPhoneController,
                              label: "Customer Phone",
                              icon: Icons.phone_outlined,
                              keyboardType: TextInputType.phone,
                              required: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter phone number';
                                }
                                if (value.length != 10) {
                                  return 'Phone number must be 10 digits';
                                }
                                if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                                  return 'Please enter valid phone number';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),
                            _buildTextFormField(
                              controller: customerVillageController,
                              label: "Customer Village",
                              icon: Icons.location_on_outlined,
                              required: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter village name';
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),
                            _buildDateField(
                              controller: saleDateController,
                              label: "Sale Date",
                              context: context,
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        // Section 2: Sold Items Toggle
                        _buildSectionCard(
                          title: "Sold Items",
                          icon: Icons.shopping_bag_outlined,
                          iconColor: AppColor.primaryForGround,
                          children: [
                            Obx(
                              () => Container(
                                decoration: BoxDecoration(
                                  color: showSoldItems.value
                                      ? AppColor.primary.withOpacity(0.05)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: showSoldItems.value
                                        ? AppColor.primary.withOpacity(0.2)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: SwitchListTile(
                                  title: Text(
                                    "Add Sold Item Details",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: AppColor.textPrimary,
                                    ),
                                  ),
                                  subtitle: Text(
                                    showSoldItems.value
                                        ? "Item details enabled"
                                        : "Toggle to add item details",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColor.textSecondary,
                                    ),
                                  ),
                                  value: showSoldItems.value,
                                  onChanged: (value) {
                                    showSoldItems.value = value;
                                  },
                                  activeColor: AppColor.primary,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 4,
                                  ),
                                ),
                              ),
                            ),

                            // Item Details Form (Shows when toggle is ON)
                            Obx(
                              () => AnimatedCrossFade(
                                duration: Duration(milliseconds: 300),
                                crossFadeState: showSoldItems.value
                                    ? CrossFadeState.showSecond
                                    : CrossFadeState.showFirst,
                                firstChild: SizedBox.shrink(),
                                secondChild: Column(
                                  children: [
                                    Divider(height: 32, color: AppColor.border),
                                    _buildTextFormField(
                                      controller: companyController,
                                      label: "Company",
                                      icon: Icons.business_outlined,
                                      validator: (value) {
                                        if (showSoldItems.value &&
                                            (value == null || value.isEmpty)) {
                                          return 'Please enter company name';
                                        }
                                        return null;
                                      },
                                    ),
                                    SizedBox(height: 16),
                                    _buildTextFormField(
                                      controller: modelController,
                                      label: "Model",
                                      icon: Icons.phone_android_outlined,
                                      validator: (value) {
                                        if (showSoldItems.value &&
                                            (value == null || value.isEmpty)) {
                                          return 'Please enter model name';
                                        }
                                        return null;
                                      },
                                    ),
                                    SizedBox(height: 16),
                                    _buildDropdownField(
                                      controller: itemCategoryController,
                                      label: "Item Category",
                                      icon: Icons.category_outlined,
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _buildTextFormField(
                                            controller: quantityController,
                                            label: "Quantity",
                                            icon: Icons.numbers,
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (showSoldItems.value &&
                                                  (value == null ||
                                                      value.isEmpty)) {
                                                return 'Enter quantity';
                                              }
                                              if (showSoldItems.value &&
                                                  int.tryParse(value!) ==
                                                      null) {
                                                return 'Invalid number';
                                              }
                                              if (showSoldItems.value &&
                                                  int.parse(value!) <= 0) {
                                                return 'Must be > 0';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 16),
                                        Expanded(
                                          child: _buildTextFormField(
                                            controller: unitPriceController,
                                            label: "Unit Price",
                                            icon: Icons.currency_rupee,
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (showSoldItems.value &&
                                                  (value == null ||
                                                      value.isEmpty)) {
                                                return 'Enter price';
                                              }
                                              if (showSoldItems.value &&
                                                  double.tryParse(value!) ==
                                                      null) {
                                                return 'Invalid price';
                                              }
                                              if (showSoldItems.value &&
                                                  double.parse(value!) <= 0) {
                                                return 'Must be > 0';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    _buildTextFormField(
                                      controller: imeiController,
                                      label: "IMEI Number",
                                      icon: Icons.tag_outlined,
                                      validator: (value) {
                                        if (showSoldItems.value &&
                                            value != null &&
                                            value.isNotEmpty) {
                                          if (value.length != 15) {
                                            return 'IMEI must be 15 digits';
                                          }
                                          if (!RegExp(
                                            r'^[0-9]+$',
                                          ).hasMatch(value)) {
                                            return 'IMEI must be numeric';
                                          }
                                        }
                                        return null;
                                      },
                                    ),
                                    SizedBox(height: 16),
                                    _buildTextFormField(
                                      controller: colorController,
                                      label: "Color",
                                      icon: Icons.palette_outlined,
                                    ),
                                    SizedBox(height: 16),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _buildTextFormField(
                                            controller: ramController,
                                            label: "RAM (GB)",
                                            icon: Icons.memory,
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (showSoldItems.value &&
                                                  value != null &&
                                                  value.isNotEmpty) {
                                                if (int.tryParse(value) ==
                                                    null) {
                                                  return 'Invalid';
                                                }
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        SizedBox(width: 16),
                                        Expanded(
                                          child: _buildTextFormField(
                                            controller: romController,
                                            label: "ROM (GB)",
                                            icon: Icons.storage,
                                            keyboardType: TextInputType.number,
                                            validator: (value) {
                                              if (showSoldItems.value &&
                                                  value != null &&
                                                  value.isNotEmpty) {
                                                if (int.tryParse(value) ==
                                                    null) {
                                                  return 'Invalid';
                                                }
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 32),

                        // Submit Button
                        Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColor.primary,
                                AppColor.primary.withOpacity(0.8),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: AppColor.primary.withOpacity(0.3),
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              _submitData();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              foregroundColor: AppColor.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.cloud_upload_outlined, size: 22),
                                SizedBox(width: 12),
                                Text(
                                  "Submit Data",
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: iconColor, size: 24),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppColor.textPrimary,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool required = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(
        fontSize: 16,
        color: AppColor.textPrimary,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label + (required ? " *" : ""),
        labelStyle: TextStyle(color: AppColor.textSecondary, fontSize: 15),
        prefixIcon: Icon(icon, color: AppColor.primary, size: 22),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.error, width: 2),
        ),
        filled: true,
        fillColor: AppColor.secondaryForGround,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _buildDropdownField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: AppColor.textSecondary, fontSize: 15),
        prefixIcon: Icon(icon, color: AppColor.primary, size: 22),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.error, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.error, width: 2),
        ),
        filled: true,
        fillColor: AppColor.secondaryForGround,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      dropdownColor: AppColor.white,
      style: TextStyle(
        fontSize: 16,
        color: AppColor.textPrimary,
        fontWeight: FontWeight.w500,
      ),
      items: [
        DropdownMenuItem(value: "SMARTPHONE", child: Text("📱 Smartphone")),
        DropdownMenuItem(value: "TABLET", child: Text("📲 Tablet")),
        DropdownMenuItem(value: "ACCESSORY", child: Text("🎧 Accessory")),
        DropdownMenuItem(value: "OTHER", child: Text("📦 Other")),
      ],
      validator: (value) {
        if (showSoldItems.value && (value == null || value.isEmpty)) {
          return 'Please select a category';
        }
        return null;
      },
      onChanged: (value) {
        controller.text = value ?? "";
      },
    );
  }

  Widget _buildDateField({
    required TextEditingController controller,
    required String label,
    required BuildContext context,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: true,
      style: TextStyle(
        fontSize: 16,
        color: AppColor.textPrimary,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label + " *",
        labelStyle: TextStyle(color: AppColor.textSecondary, fontSize: 15),
        prefixIcon: Icon(
          Icons.calendar_today_outlined,
          color: AppColor.primary,
          size: 22,
        ),
        suffixIcon: Icon(Icons.arrow_drop_down, color: AppColor.textSecondary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.border, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColor.primary, width: 2),
        ),
        filled: true,
        fillColor: AppColor.secondaryForGround,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(
                  primary: AppColor.primary,
                  onPrimary: AppColor.white,
                  surface: AppColor.white,
                  onSurface: AppColor.textPrimary,
                ),
              ),
              child: child!,
            );
          },
        );
        if (pickedDate != null) {
          controller.text =
              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
        }
      },
    );
  }

  void _submitData() {
    // Validate form
    if (!_formKey.currentState!.validate()) {
      Get.snackbar(
        "Validation Error",
        "Please fix all errors before submitting",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: AppColor.error,
        colorText: AppColor.white,
        duration: Duration(seconds: 3),
        icon: Icon(Icons.error_outline, color: AppColor.white),
        borderRadius: 12,
        margin: EdgeInsets.all(16),
      );
      return;
    }

    // Prepare data
    final Map<String, dynamic> data = {
      "customerName": customerNameController.text.trim(),
      "customerPhone": customerPhoneController.text.trim(),
      "customerVillage": customerVillageController.text.trim(),
      "saleDate": saleDateController.text.isEmpty
          ? "${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}"
          : saleDateController.text,
    };

    // Add sold items only if toggle is enabled
    if (showSoldItems.value) {
      data["soldItems"] = [
        {
          "company": companyController.text.trim(),
          "model": modelController.text.trim(),
          "itemCategory": itemCategoryController.text.trim(),
          "quantity": int.tryParse(quantityController.text) ?? 0,
          "unitPrice": double.tryParse(unitPriceController.text) ?? 0.0,
          "imei": imeiController.text.trim(),
          "color": colorController.text.trim(),
          "ram": int.tryParse(ramController.text) ?? 0,
          "rom": int.tryParse(romController.text) ?? 0,
        },
      ];
    }

    // Submit data
    dataController.updateData(data);
  }
}
