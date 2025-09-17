import 'package:akf/widgets/custom_appBar.dart';
import 'package:akf/widgets/custom_button_widget.dart';
import 'package:flutter/material.dart';

class AddAccountScreen extends StatefulWidget {
  @override
  _AddAccountScreenState createState() => _AddAccountScreenState();
}

class _AddAccountScreenState extends State<AddAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _accountHolderNameController = TextEditingController();
  final TextEditingController _accountNumberController = TextEditingController();
  final TextEditingController _ifscCodeController = TextEditingController();
  final TextEditingController _bankNameController = TextEditingController();

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Handle form submission
      print("Account Holder Name: ${_accountHolderNameController.text}");
      print("Account Number: ${_accountNumberController.text}");
      print("IFSC Code: ${_ifscCodeController.text}");
      print("Bank Name: ${_bankNameController.text}");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bank account details submitted successfully!')),
      );

      // Clear the fields
      _accountHolderNameController.clear();
      _accountNumberController.clear();
      _ifscCodeController.clear();
      _bankNameController.clear();
    }
  }

  @override
  void dispose() {
    _accountHolderNameController.dispose();
    _accountNumberController.dispose();
    _ifscCodeController.dispose();
    _bankNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Add Bank Account (बैंक खाता जोड़ें)", showBack: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.disabled, // Validate only on submit
          child: ListView(
            children: [
              // Account Holder Name
              TextFormField(
                controller: _accountHolderNameController,
                decoration: InputDecoration(
                  labelText: 'Account Holder Name (खाताधारक का नाम)',
                  hintText: 'Enter account holder name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter account holder name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),

              // Account Number
              TextFormField(
                controller: _accountNumberController,
                decoration: InputDecoration(
                  labelText: 'Account Number (खाता संख्या)',
                  hintText: 'Enter account number',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter account number';
                  } else if (value.length < 9 || value.length > 18) {
                    return 'Account number must be between 9 and 18 digits';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),

              // IFSC Code
              TextFormField(
                controller: _ifscCodeController,
                decoration: InputDecoration(
                  labelText: 'IFSC Code (आईएफएससी कोड)',
                  hintText: 'Enter IFSC code',
                  border: OutlineInputBorder(),
                ),
                textCapitalization: TextCapitalization.characters,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter IFSC code';
                  } else if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(value)) {
                    return 'Enter a valid IFSC code';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),

              // Bank Name
              TextFormField(
                controller: _bankNameController,
                decoration: InputDecoration(
                  labelText: 'Bank Name (बैंक का नाम)',
                  hintText: 'Enter bank name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter bank name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24.0),

              // Submit Button
              CustomButtonWidget(label: "Submit (जमा करें)", onPressed: _submitForm)
            ],
          ),
        ),
      ),
    );
  }
}
