import 'package:akf/widgets/custom_appBar.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import '../../Constants/app_colors.dart';
import '../../models/requests/add_benifeciory_request.dart';
import '../../viewmodels/add_benificory_controller.dart';
import '../../widgets/custom_text_field_widget.dart';
import 'package:intl/intl.dart';

// class AddBeneficiaryScreen extends StatefulWidget {
//   const AddBeneficiaryScreen({super.key});
//
//   @override
//   State<AddBeneficiaryScreen> createState() => _AddBeneficiaryScreenState();
// }
//
// class _AddBeneficiaryScreenState extends State<AddBeneficiaryScreen> {
//   final AddBeneficiaryController _controller = Get.put(AddBeneficiaryController());
//   final List<TextEditingController> nameControllers = [];
//   final List<TextEditingController> mobileControllers = [];
//   final List<TextEditingController> addressControllers = [];
//
//   @override
//   void initState() {
//     super.initState();
//     _addBeneficiary(); // Start with one form
//   }
//
//   @override
//   void dispose() {
//     for (var controller in [
//       ...nameControllers,
//       ...mobileControllers,
//       ...addressControllers
//     ]) {
//       controller.dispose();
//     }
//     super.dispose();
//   }
//
//   void _addBeneficiary() {
//     setState(() {
//       nameControllers.add(TextEditingController());
//       mobileControllers.add(TextEditingController());
//       addressControllers.add(TextEditingController());
//     });
//   }
//
//   void _removeBeneficiary(int index) {
//     setState(() {
//       nameControllers.removeAt(index);
//       mobileControllers.removeAt(index);
//       addressControllers.removeAt(index);
//     });
//   }
//
//   void _submitData() {
//     List<Map<String, String>> beneficiaries = [];
//
//     for (int i = 0; i < nameControllers.length; i++) {
//       if (nameControllers[i].text.isEmpty ||
//           mobileControllers[i].text.isEmpty ||
//           addressControllers[i].text.isEmpty) {
//         Fluttertoast.showToast(
//           msg: "Please fill all fields for Beneficiary ${i + 1}",
//           backgroundColor: Colors.red,
//           textColor: Colors.white,
//         );
//         return;
//       }
//       beneficiaries.add({
//         'name': nameControllers[i].text,
//         'mobile': mobileControllers[i].text,
//         'address': addressControllers[i].text,
//       });
//     }
//
//     print("Submitting Beneficiaries: $beneficiaries");
//     Fluttertoast.showToast(
//       msg: "Submitted ${beneficiaries.length} beneficiaries",
//       backgroundColor: Colors.green,
//       textColor: Colors.white,
//     );
//   }
//
//   Widget _buildBeneficiaryCard(int index) {
//     final bool showDeleteButton = nameControllers.length > 1;
//
//     return Container(
//       margin: const EdgeInsets.only(left: 12,right: 12, bottom: 10),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.lightestPrimary,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.primary, width: 1),
//       ),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "Beneficiary ${index + 1}",
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: AppColors.primary,
//                 ),
//               ),
//               if (showDeleteButton)
//                 IconButton(
//                   icon: const Icon(Icons.delete, color: Colors.red,size: 18,),
//                   onPressed: () => _removeBeneficiary(index),
//                 ),
//             ],
//           ),
//           const SizedBox(height: 5),
//
//           // 🔹 Name Field
//           CustomTextFieldWidget(
//             controller: nameControllers[index],
//             hintText: "Name नाम",
//             icon: Icons.person,
//             borderColor: AppColors.grey,
//           ),
//           const SizedBox(height: 10),
//
//           // 🔹 Mobile Field
//           CustomTextFieldWidget(
//             controller: mobileControllers[index],
//             hintText: "Mobile Number मोबाइल नंबर",
//             icon: Icons.phone,
//             inputType: TextInputType.phone,
//             borderColor: AppColors.grey,
//             maxLength: 10,
//           ),
//           const SizedBox(height: 10),
//
//           // 🔹 Address Field
//           CustomTextFieldWidget(
//             controller: addressControllers[index],
//             hintText: "Address पता",
//             icon: Icons.location_on,
//             borderColor: AppColors.grey,
//           ),
//           const SizedBox(height: 10),
//
//           // 🔹 Project Field (Multi-line)
//           TextFormField(
//             maxLines: 3,
//             decoration: InputDecoration(
//               hintText: "Project परियोजना",
//               hintStyle: const TextStyle(color: AppColors.hintTextGrey),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: AppColors.grey),
//               ),
//               enabledBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: AppColors.grey),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: const BorderSide(color: AppColors.primary),
//               ),
//               contentPadding:
//               const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(title: "Add Beneficiary \nलाभार्थी जोड़ें",showBack: true,),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     ListView.builder(
//                       shrinkWrap: true,
//                       physics: const NeverScrollableScrollPhysics(),
//                       itemCount: nameControllers.length,
//                       itemBuilder: (context, index) {
//                         return _buildBeneficiaryCard(index);
//                       },
//                     ),
//                     const SizedBox(height: 10),
//                     ElevatedButton(
//                       onPressed: _addBeneficiary,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppColors.primary,
//                       ),
//                       child: const Text(
//                         "Add More लाभार्थी जोड़ें",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                     ),
//                     const SizedBox(height: 80),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(12.0),
//           child: SizedBox(
//             width: double.infinity,
//             height: 50,
//             child: ElevatedButton(
//               onPressed: _submitData,
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//               child: const Text(
//                 "Submit All Data जमा करना",
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


class AddBeneficiaryScreen extends StatefulWidget {
  const AddBeneficiaryScreen({super.key});

  @override
  State<AddBeneficiaryScreen> createState() => _AddBeneficiaryScreenState();
}

class _AddBeneficiaryScreenState extends State<AddBeneficiaryScreen> {
  final AddBeneficiaryController _controller = Get.put(AddBeneficiaryController());

  final List<TextEditingController> nameControllers = [];
  final List<TextEditingController> mobileControllers = [];
  final List<TextEditingController> addressControllers = [];
  final List<TextEditingController> projectControllers = [];

  @override
  void initState() {
    super.initState();
    _addBeneficiary();
  }

  @override
  void dispose() {
    for (var controller in [
      ...nameControllers,
      ...mobileControllers,
      ...addressControllers,
      ...projectControllers,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addBeneficiary() {
    setState(() {
      nameControllers.add(TextEditingController());
      mobileControllers.add(TextEditingController());
      addressControllers.add(TextEditingController());
      projectControllers.add(TextEditingController());
    });
  }

  void _removeBeneficiary(int index) {
    setState(() {
      nameControllers.removeAt(index);
      mobileControllers.removeAt(index);
      addressControllers.removeAt(index);
      projectControllers.removeAt(index);
    });
  }

  Future<void> _submitData() async {
    // Validate
    for (int i = 0; i < nameControllers.length; i++) {
      if (nameControllers[i].text.isEmpty ||
          mobileControllers[i].text.isEmpty ||
          addressControllers[i].text.isEmpty) {
        Fluttertoast.showToast(
          msg: "Please fill all fields for Beneficiary ${i + 1}",
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
        return;
      }
    }

    final String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // Build beneficiary list
    final List<Map<String, dynamic>> beneficiaries = [];
    for (int i = 0; i < nameControllers.length; i++) {
      beneficiaries.add({
        "name": nameControllers[i].text,
        "mobile": mobileControllers[i].text,
        "address": addressControllers[i].text,
        "date": currentDate,
        "project": projectControllers[i].text,
      });
    }

    // Create request
    final request = AddBeneficiaryRequest(beneficiaries: beneficiaries);

    // Call API once
    await _controller.addBeneficiary(request, context);
  }


  Widget _buildBeneficiaryCard(int index) {
    final bool showDeleteButton = nameControllers.length > 1;

    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10,top: 5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightestPrimary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Beneficiary ${index + 1}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              if (showDeleteButton)
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red, size: 18),
                  onPressed: () => _removeBeneficiary(index),
                ),
            ],
          ),
          const SizedBox(height: 5),

          // 🔹 Name Field
          CustomTextFieldWidget(
            controller: nameControllers[index],
            hintText: "Name नाम",
            icon: Icons.person,
            borderColor: AppColors.grey,
          ),
          const SizedBox(height: 10),

          // 🔹 Mobile Field
          CustomTextFieldWidget(
            controller: mobileControllers[index],
            hintText: "Mobile Number मोबाइल नंबर",
            icon: Icons.phone,
            inputType: TextInputType.phone,
            borderColor: AppColors.grey,
            maxLength: 10,
          ),
          const SizedBox(height: 10),

          // 🔹 Address Field
          CustomTextFieldWidget(
            controller: addressControllers[index],
            hintText: "Address पता",
            icon: Icons.location_on,
            borderColor: AppColors.grey,
          ),
          const SizedBox(height: 10),

          // 🔹 Project Field (Multi-line)
          TextFormField(
            controller: projectControllers[index],
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Project परियोजना",
              hintStyle: const TextStyle(color: AppColors.hintTextGrey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.grey),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.grey),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: "Add Beneficiary \nलाभार्थी जोड़ें", showBack: true),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: nameControllers.length,
                      itemBuilder: (context, index) {
                        return _buildBeneficiaryCard(index);
                      },
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addBeneficiary,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                      ),
                      child: const Text(
                        "Add More लाभार्थी जोड़ें",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: Obx(() {
              return ElevatedButton(
                onPressed: _controller.isLoading.value ? null : _submitData,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: _controller.isLoading.value
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  "Submit All Data जमा करना",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

