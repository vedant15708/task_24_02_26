import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyFormApp());
}

class MyFormApp extends StatelessWidget {
  const MyFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserForm(),
    );
  }
}

class UserForm extends StatefulWidget {
  const UserForm({super.key});

  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _addressController = TextEditingController();
  final _dobController = TextEditingController();
  String? _country = 'India';
  String? _state;
  String? _city;
  bool _submitted = false;

  String _submittedName = '';
  String _submittedPhone = '';
  String _submittedEmail = '';
  String _submittedAge = '';
  String _submittedAddress = '';
  String _submittedDOB = '';
  String _submittedCountry = '';
  String _submittedState = '';
  String _submittedCity = '';

  final Map<String, List<String>> _cityOptions = {
    "Gujarat": ["Ahmedabad", "Surat", "Vadodara", "Rajkot", "Bhavnagar"],
    "Maharashtra": ["Mumbai", "Pune", "Nagpur", "Nashik", "Aurangabad"],
    "Rajasthan": ["Jaipur", "Udaipur", "Jodhpur", "Kota", "Ajmer"],
    "Karnataka": ["Bengaluru", "Mysuru", "Mangalore", "Hubli", "Belagavi"],
    "Madhya Pradesh": ["Indore", "Bhopal", "Gwalior", "Jabalpur", "Ujjain"],
  };

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd/MM/yyyy').format(pickedDate);
      setState(() {
        _dobController.text = formattedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Form", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  _buildTextField(
                    label: "Name",
                    controller: _nameController,
                    maxLength: 10,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
                    ],
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Name should not be empty";
                      } else if (value.trim().length < 3) {
                        return "Name must be at least 3 characters long";
                      } else if (!RegExp(
                        r'^[a-zA-Z\s]+$',
                      ).hasMatch(value.trim())) {
                        return "Only letters are allowed";
                      }
                      return null;
                    },
                  ),
                  _buildTextField(
                    label: "Phone Number",
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Phone number should not be empty";
                      } else if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
                        return "Enter a valid 10-digit phone number";
                      }
                      return null;
                    },
                  ),
                  _buildTextField(
                    label: "Email",
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Email address should not be empty";
                      } else if (!RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      ).hasMatch(value)) {
                        return "Enter a valid email address";
                      }
                      return null;
                    },
                  ),
                  _buildTextField(
                    label: "Age",
                    controller: _ageController,
                    keyboardType: TextInputType.number,
                  ),
                  _buildTextField(
                    label: "Address",
                    controller: _addressController,
                    maxLines: 2,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: TextFormField(
                      controller: _dobController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: "DOB",
                        hintText: "dd/MM/yyyy",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      onTap: () => _selectDate(context),
                    ),
                  ),
                  _buildDropdown(
                    label: "Country",
                    value: _country,
                    items: const ["India", "USA", "UK", "Canada"],
                    onChanged: (val) => setState(() => _country = val),
                  ),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    label: "State",
                    value: _state,
                    items: _cityOptions.keys.toList(),
                    onChanged: (val) {
                      setState(() {
                        _state = val;
                        _city = null;
                      });
                    },
                    validatorMsg: "State should not be empty",
                  ),
                  const SizedBox(height: 8),
                  _buildDropdown(
                    label: "City",
                    value: _city,
                    items: _state != null ? _cityOptions[_state]! : [],
                    onChanged: (val) => setState(() => _city = val),
                    validatorMsg: "City should not be empty",
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          _submitted = true;

                          // Save submitted values
                          _submittedName = _nameController.text;
                          _submittedPhone = _phoneController.text;
                          _submittedEmail = _emailController.text;
                          _submittedAge = _ageController.text;
                          _submittedAddress = _addressController.text;
                          _submittedDOB = _dobController.text;
                          _submittedCountry = _country ?? '';
                          _submittedState = _state ?? '';
                          _submittedCity = _city ?? '';

                          _nameController.clear();
                          _phoneController.clear();
                          _emailController.clear();
                          _ageController.clear();
                          _addressController.clear();
                          _dobController.clear();
                          _country = 'India';
                          _state = null;
                          _city = null;
                        });
                      }
                    },
                    child: const Text("SUBMIT"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (_submitted) _buildUserDetails(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType? keyboardType,
    int maxLines = 1,
    int? maxLength,
    String? hintText,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        maxLength: maxLength,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          labelText: label,
          hintText: hintText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          errorStyle: const TextStyle(color: Colors.red),
        ),
        validator: validator,
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required List<String> items,
    required Function(String?) onChanged,
    String? value,
    String? validatorMsg,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
      validator: validatorMsg != null
          ? (val) => val == null ? validatorMsg : null
          : null,
    );
  }

  Widget _buildUserDetails() {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.95,
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _detailText("Name", _submittedName),
                _detailText("Phone", _submittedPhone),
                _detailText("Email", _submittedEmail),
                _detailText("Age", _submittedAge),
                _detailText("Address", _submittedAddress),
                _detailText("DOB", _submittedDOB),
                _detailText("Country", _submittedCountry),
                _detailText("State", _submittedState),
                _detailText("City", _submittedCity),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailText(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 16,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black87, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
