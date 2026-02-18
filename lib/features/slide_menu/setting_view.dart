import 'package:flutter/material.dart';

class SettingView extends StatefulWidget {
  const SettingView({super.key});

  @override
  State<SettingView> createState() => _SettingViewState();
}

class _SettingViewState extends State<SettingView> {
  String? selectedLocation;
  String? selectedLanguage;
  String? selectedTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Country"),
            const SizedBox(height: 20),

            _buildDropdown(
              value: selectedLocation,
              hint: "Choose",
              items: const [
                DropdownMenuItem(value: "Cairo", child: Text("Cairo")),
                DropdownMenuItem(value: "Alexandria", child: Text("Alexandria")),
                DropdownMenuItem(value: "Sharqia", child: Text("Sharqia")),
              ],
              onChanged: (value) {
                setState(() => selectedLocation = value);
              },
            ),

            const SizedBox(height: 25),

            const Text("Language"),
            const SizedBox(height: 20),

            _buildDropdown(
              value: selectedLanguage,
              hint: "Choose",
              items: const [
                DropdownMenuItem(value: "English", child: Text("English")),
                DropdownMenuItem(value: "Arabic", child: Text("Arabic")),
                DropdownMenuItem(value: "French", child: Text("French")),
              ],
              onChanged: (value) {
                setState(() => selectedLanguage = value);
              },
            ),

            const SizedBox(height: 25),
            // -------------------- THEME MODE --------------------
            const Text("Theme Mode"),
            const SizedBox(height: 20),

            _buildDropdown(
              value: selectedTheme,
              hint: "Choose",
              items: const [
                DropdownMenuItem(value: "Dark", child: Text("Dark")),
                DropdownMenuItem(value: "Light", child: Text("Light")),
              ],
              onChanged: (value) {
                setState(() => selectedTheme = value);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 50,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          alignment: Alignment.center,
          hint: Center(child: Text(hint)),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
