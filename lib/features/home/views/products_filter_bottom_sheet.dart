import 'package:flutter/material.dart';
import 'package:pollo_app/core/widgets/custom_button.dart';
import '../../../core/sources/app_colors.dart';
import '../../../core/sources/styles.dart';

class ProductsFilterBottomSheet extends StatefulWidget {
  const ProductsFilterBottomSheet({super.key});

  @override
  State<ProductsFilterBottomSheet> createState() =>
      _ProductsFilterBottomSheetState();
}

class _ProductsFilterBottomSheetState
    extends State<ProductsFilterBottomSheet> {

  RangeValues rangeValues = const RangeValues(200, 300);
  String? selectedLocation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Center(
            child: Text(
              "Filters",
              style: TextStyles.style22SemiBold(),
            ),
          ),

          const SizedBox(height: 20),

          /// ---- Price Range ----
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Price Range',
                style: TextStyles.style16Medium(),
              ),
              Text(
                '${rangeValues.start.toInt()} EGP - ${rangeValues.end.toInt()} EGP',
                style: TextStyles.style14Medium(
                  color: AppColors.secondaryText,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          RangeSlider(
            values: rangeValues,
            min: 0,
            max: 1000,
            divisions: 100,
            activeColor: AppColors.primary,
            inactiveColor: const Color(0xffECECEC),
            onChanged: (RangeValues values) {
              setState(() {
                rangeValues = values;
              });
            },
          ),

          const SizedBox(height: 30),

          Text(
            "Location",
            style: TextStyles.style16Medium(),
          ),
          const SizedBox(height: 10),
          Center(
            child: Container(
              height: 50,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedLocation,
                  hint: Center(child: const Text("Choose")),
                  items: const [
                    DropdownMenuItem(value: "Cairo", child: Text("Cairo")),
                    DropdownMenuItem(value: "Alexandria", child: Text("Alexandria")),
                    DropdownMenuItem(value: "Sharqia", child: Text("Sharqia")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedLocation = value;
                    });
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 40),

          /// ---- Search Button ----
   CustomButton(text: 'Search', onPressed: (){}, width: double.infinity, height: 60)
        ],
      ),
    );
  }
}
