import 'package:akf/viewmodels/gram_controller.dart';
import 'package:akf/viewmodels/panchayat_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../Constants/app_colors.dart';
import '../../constants/app_keys.dart';
import '../../models/requests/registration_request.dart';
import '../../services/sharedpreferences_service.dart';
import '../../viewmodels/block_controller.dart';
import '../../viewmodels/city_controller.dart';
import '../../viewmodels/registration_controller.dart';
import '../../widgets/custom_button_widget.dart';
import '../../widgets/custom_text_field_widget.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final RegistrationController controller = Get.put(RegistrationController());
  final CityController cityController = Get.put(CityController());
  final BlockController blockController = Get.put(BlockController());
  final PanchayatController panchayatController = Get.put(PanchayatController());
  final GramController gramController = Get.put(GramController());

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _amountController = TextEditingController();
  final _committeeController = TextEditingController();
  final _upiController = TextEditingController();
  String? selectedStateValue;
  String? selectedState;
  String? selectedCity;
  String? selectedBlock;
  String? selectedGram;
  String? selectedPanchayat;

  final List<Map<String, String>> states = [
    {"label": "Uttar Pradesh", "value": "01"},
  ];

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;
  String? selectedMission;


  @override
  void initState() {
    super.initState();
    _loadSelectedMission();
  }

  Future<void> _loadSelectedMission() async {
    final prefs = await SharedPreferencesService.getInstance();
    setState(() {
      selectedMission = prefs.getString(AppKeys.selectedMission) ?? '';
    });
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      final request = RegistrationRequest(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        mobile: _mobileController.text.trim(),
        password: _passwordController.text.trim(),
        passwordConfirmation: _confirmPasswordController.text.trim(),
        state: selectedStateValue ?? "",
        city: selectedCity ?? "",
        block: selectedBlock ?? "",
        panchayat: selectedPanchayat ?? "",
        gram: selectedGram ?? "",
        amount: int.tryParse(_amountController.text.trim()) ?? 0,
        committee: _committeeController.text.trim(),
        upi: _upiController.text.trim(),
      );
      controller.register(request);
      final prefs = await SharedPreferencesService.getInstance();
      await prefs.remove(AppKeys.selectedMission);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Registration (पंजीकरण)"),
        backgroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFb9e3fe),
              Color(0xFFdff1ff),
              Color(0xFFf0f8ff),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(size.width * 0.04),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Name
                        CustomTextFieldWidget(
                          controller: _nameController,
                          hintText: "Enter Full Name (पूरा नाम दर्ज करें)",
                          icon: Icons.person,
                          validator: (v) => v == null || v.isEmpty
                              ? "Enter your name (अपना नाम दर्ज करें)"
                              : null,
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Email
                        CustomTextFieldWidget(
                          controller: _emailController,
                          hintText: "Enter Email (ईमेल दर्ज करें)",
                          icon: Icons.email,
                          inputType: TextInputType.emailAddress,
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return "Enter your email (अपना ईमेल दर्ज करें)";
                            }
                            final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                            return emailRegex.hasMatch(v)
                                ? null
                                : "Enter valid email (मान्य ईमेल दर्ज करें)";
                          },
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Mobile
                        CustomTextFieldWidget(
                          controller: _mobileController,
                          hintText: "Enter Mobile No. (मोबाइल नंबर दर्ज करें)",
                          icon: Icons.phone,
                          inputType: TextInputType.phone,
                          maxLength: 10,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return "Enter mobile number (मोबाइल नंबर दर्ज करें)";
                            }
                            return v.length == 10
                                ? null
                                : "Enter 10-digit number (10 अंकों का नंबर दर्ज करें)";
                          },
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Password
                        CustomTextFieldWidget(
                          controller: _passwordController,
                          hintText: "Enter Password (पासवर्ड दर्ज करें)",
                          icon: Icons.lock,
                          isPassword: true,
                          obscured: obscurePassword,
                          toggleObscured: () => setState(
                                () => obscurePassword = !obscurePassword,
                          ),
                          validator: (value) {
                            List<String> errors = [];

                            if (value == null || value.isEmpty) {
                              errors.add(
                                  'Please enter your password (कृपया अपना पासवर्ड दर्ज करें)');
                            } else {
                              if (value.length < 6) {
                                errors.add('At least 6 characters (कम से कम 6 अक्षर)');
                              }
                              if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
                                errors.add('Must be one capital letter (एक बड़ा अक्षर होना चाहिए)');
                              }
                              if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
                                errors.add('Must be one number (एक अंक होना चाहिए)');
                              }
                              if (!RegExp(r'(?=.*[!@#$%^&*(),.?":{}|<>])').hasMatch(value)) {
                                errors.add('Must be one symbol (एक प्रतीक होना चाहिए)');
                              }
                            }

                            return errors.isNotEmpty ? errors.join('\n') : null;
                          },
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Confirm Password
                        CustomTextFieldWidget(
                          controller: _confirmPasswordController,
                          hintText: "Confirm Password (पासवर्ड की पुष्टि करें)",
                          icon: Icons.lock,
                          isPassword: true,
                          obscured: obscureConfirmPassword,
                          toggleObscured: () => setState(
                                () => obscureConfirmPassword = !obscureConfirmPassword,
                          ),
                          validator: (v) => v == _passwordController.text
                              ? null
                              : "Passwords do not match (पासवर्ड मेल नहीं खा रहा)",
                        ),
                        SizedBox(height: size.height * 0.02),

                        // State Dropdown
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: "State (राज्य)",
                            labelStyle: const TextStyle(color: AppColors.hintTextGrey),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: AppColors.boreGrey),
                            ),
                          ),
                          value: selectedStateValue,
                          items: states
                              .map((state) => DropdownMenuItem(
                            value: state["value"], // API value
                            child: Text(state["label"]!), // Label for UI
                          ))
                              .toList(),
                          onChanged: (val) {
                            setState(() {
                              selectedStateValue = val;
                              selectedCity = null; // reset dependent dropdowns
                            });
                            if (val != null) {
                              int stateId = int.tryParse(val) ?? 1;
                              cityController.fetchCities(stateId);
                            }
                          },
                          validator: (val) => val == null ? "Select State" : null,
                        ),

                        SizedBox(height: size.height * 0.02),

                        // City Dropdown
                        Obx(() {
                          if (cityController.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return _buildDropdown(
                            label: "City (शहर)",
                            value: selectedCity,
                            items: cityController.cities.map((c) => c.city).toList(),
                            onChanged: (v) {
                              setState(() {
                                selectedCity = v;
                                selectedBlock = null;
                              });
                              if (v != null) blockController.fetchBlocks(v);
                            },
                          );
                        }),
                        SizedBox(height: size.height * 0.02),

                        // Block Dropdown
                        Obx(() {
                          if (blockController.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return _buildDropdown(
                            label: "Block (ब्लॉक)",
                            value: selectedBlock,
                            items: blockController.blocks.map((b) => b.block).toList(),
                            onChanged: (v) {
                              setState(() {
                                selectedBlock = v;
                                selectedPanchayat = null;
                              });
                              if (v != null) panchayatController.fetchPanchayats(v);
                            },
                          );
                        }),
                        SizedBox(height: size.height * 0.02),

                        // Panchayat Dropdown
                        Obx(() {
                          if (panchayatController.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return _buildDropdown(
                            label: "Panchayat (पंचायत)",
                            value: selectedPanchayat,
                            items: panchayatController.panchayats.map((p) => p.panchayat).toList(),
                            onChanged: (v) {
                              setState(() {
                                selectedPanchayat = v;
                                selectedGram = null;
                              });
                              if (v != null) gramController.fetchGrams(v);
                            },
                          );
                        }),
                        SizedBox(height: size.height * 0.02),

                        // Gram Dropdown
                        Obx(() {
                          if (gramController.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }
                          return _buildDropdown(
                            label: "Gram (ग्राम)",
                            value: selectedGram,
                            items: gramController.grams.map((g) => g.gram).toList(),
                            onChanged: (v) => setState(() => selectedGram = v),
                          );
                        }),
                        SizedBox(height: size.height * 0.02),

                        // Amount
                        CustomTextFieldWidget(
                          controller: _amountController,
                          hintText: "Enter Amount (राशि दर्ज करें)",
                          icon: Icons.money,
                          inputType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Committee
                        CustomTextFieldWidget(
                          controller: _committeeController,
                          hintText: selectedMission != null && selectedMission!.isNotEmpty
                              ? "Enter Committee for $selectedMission (समिति दर्ज करें)"
                              : "Enter Committee for $selectedMission (समिति दर्ज करें)",
                          icon: Icons.group,
                        ),
                        SizedBox(height: size.height * 0.02),

                        // UPI
                        CustomTextFieldWidget(
                          controller: _upiController,
                          hintText: "Enter UPI ID (यूपीआई आईडी दर्ज करें)",
                          icon: Icons.account_balance_wallet,
                          validator: (v) => v == null || v.isEmpty
                              ? "Enter UPI ID (यूपीआई आईडी दर्ज करें)"
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.01),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Obx(() {
                  return CustomButtonWidget(
                    label: "Register (पंजीकरण करें)",
                    onPressed: _register,
                    isLoading: controller.isLoading.value,
                    height: size.height * 0.06,
                  );
                }),
              ),
              SizedBox(height: size.height * 0.01),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.hintTextGrey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.boreGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.boreGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      value: value,
      items: items
          .map((e) => DropdownMenuItem(
        value: e,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(e),
        ),
      ))
          .toList(),
      onChanged: onChanged,
      validator: (val) => val == null ? "Select $label" : null,
    );
  }
}
