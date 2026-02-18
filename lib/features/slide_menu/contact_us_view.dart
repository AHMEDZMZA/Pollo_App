import 'package:flutter/material.dart';
import 'package:pollo_app/core/widgets/custom_button.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ContactUsModel> contactUsList = [
      ContactUsModel(
        iconData: Icons.phone,
        title: "Phone Number",
        contact: "+966 55 123 4567",
        buttonTitle: "Call Now",
        onButtonTapped: () {},
      ),
      ContactUsModel(
        iconData: Icons.add_box_outlined,
        title: "WhatsApp",
        contact: "+966 55 123 4567",
        buttonTitle: "Contact",
        onButtonTapped: () {},
      ),
      ContactUsModel(
        iconData: Icons.email,
        title: "Email",
        contact: "info@pollo.com",
        buttonTitle: "Contact",
        onButtonTapped: () {},
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Contact Us"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: GridView.builder(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 164 / 219,
          ),
          itemCount: contactUsList.length,
          itemBuilder: (context, index) {
            final item = contactUsList[index];
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 7.5,
                vertical: 16,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ICON CIRCLE
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(item.iconData, size: 28, color: Colors.blue),
                  ),

                  // TITLE
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  // CONTACT INFO
                  Text(
                    item.contact,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  // BUTTON
                  CustomButton(
                    text: item.buttonTitle,
                    onPressed: () {},
                    width: 149,
                    height: 49,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// MODEL
class ContactUsModel {
  final IconData iconData;
  final String title;
  final String contact;
  final String buttonTitle;
  final VoidCallback onButtonTapped;

  ContactUsModel({
    required this.iconData,
    required this.title,
    required this.contact,
    required this.buttonTitle,
    required this.onButtonTapped,
  });
}
