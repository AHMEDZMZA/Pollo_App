import 'package:flutter/material.dart';

import '../../../core/sources/app_colors.dart';
import '../../../core/sources/images_app.dart';
import '../../../core/sources/styles.dart';
import '../../../core/widgets/custom_text_from_filed.dart';

class ProductPetAnimal extends StatefulWidget {
  const ProductPetAnimal({super.key});

  @override
  State<ProductPetAnimal> createState() => _ProductPetAnimalState();
}

class _ProductPetAnimalState extends State<ProductPetAnimal> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomTextFromFiled(
                    hintText: 'What are you looking for?',
                    textInputType: TextInputType.text,
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.filter_alt_outlined,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Showing: ',
                          style: TextStyles.style14Medium(
                            color: AppColors.secondaryText,
                          ),
                        ),
                        TextSpan(
                          text: '1199 Results for Cats',
                          style: TextStyles.style14Medium(),
                        ),
                      ],
                    ),
                  ),
                ),
                DropdownButton<String>(
                  value: selectedValue,
                  items:
                      ['Recent', 'Low price', 'Nearest', 'High price'].map((
                        String value,
                      ) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      selectedValue = newValue;
                    });
                  },
                  hint: Text('Sort by'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Divider(height: 0, color: AppColors.border, thickness: 0.5),
            const SizedBox(height: 10),
            Row(
              children: [
                Text('Featured Ads ', style: TextStyles.style14Medium()),
                const Spacer(),
                Text(
                  'See all',
                  style: TextStyles.style14Medium(color: AppColors.primary),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 12,
                  color: AppColors.primary,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    width: double.infinity,
                    height: 160,
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 150,
                          height: 155,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              bottomLeft: Radius.circular(10),
                            ),
                          ),
                          child: Image.asset(
                            ImagesApp.doctorImage,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Cat',
                                      style: TextStyles.style14Medium(),
                                    ),
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.favorite_border,
                                        color: Colors.grey,
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Price : 500 L.E',
                                  style: TextStyles.style14Medium(),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    Icon(
                                      Icons.star_border,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    Icon(
                                      Icons.star_border,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    SizedBox(width: 5),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      size: 14,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'Sharkia - Zagazig',
                                      style: TextStyles.style12Medium(
                                        color: AppColors.secondaryText,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  '5 days ago',
                                  style: TextStyles.style12Medium(
                                    color: AppColors.secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
