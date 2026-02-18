import 'package:flutter/material.dart';
import 'package:pollo_app/core/widgets/custom_text.dart';
import 'package:pollo_app/core/widgets/custom_text_from_filed.dart';
import 'package:pollo_app/features/home/views/sub_category_view.dart';
import '../../../core/sources/images_app.dart';
import '../../slide_menu/side_menu.dart';
import '../data/model.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        endDrawer: const SideMenu(),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(ImagesApp.logoImage, width: 86, height: 38),
                        Builder(
                          builder: (context) {
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: IconButton(
                                onPressed: () {
                                  Scaffold.of(context).openEndDrawer();
                                },
                                icon: Icon(Icons.manage_search),
                              ),
                            );
                          }
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    CustomTextFromFiled(
                      hintText: 'What are you looking for?',
                      textInputType: TextInputType.text,
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                    ),
                    const SizedBox(height: 10),
                    Image.asset(
                      ImagesApp.bannerImage,
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 10),
                    CustomText(
                      text: "Categories",
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SubCategoryView(category: categories[index],),
                            ),
                          );
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(ImagesApp.logoImage, width: 50, height: 50),
                            const SizedBox(height: 5),
                            CustomText(
                              text: "Category $index",
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: 22,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.9,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
