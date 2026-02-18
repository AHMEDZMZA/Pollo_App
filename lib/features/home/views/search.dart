import 'package:flutter/material.dart';
import 'package:pollo_app/features/home/views/products_filter_bottom_sheet.dart';
import '../../../core/widgets/custom_text_from_filed.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ───────── Search Row ─────────
            Row(
              children: [
                Expanded(
                  child: CustomTextFromFiled(
                    hintText: 'What are you looking for?',
                    textInputType: TextInputType.text,
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  ),
                ),
                const SizedBox(width: 10),

                /// ---- FILTER BUTTON ----
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      builder: (context) => const ProductsFilterBottomSheet(),
                    );
                  },
                  icon: const Icon(
                    Icons.filter_alt_outlined,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ───────── Search History Title ─────────
            const Text(
              'Search History',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // ───────── History List ─────────
            Expanded(
              child: ListView.builder(
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('White Cat', style: TextStyle(fontSize: 16)),

                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.subdirectory_arrow_left_rounded,
                            color: Colors.grey,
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
