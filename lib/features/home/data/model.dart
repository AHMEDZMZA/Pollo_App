import '../../../core/sources/images_app.dart';

class CategoryModel {
  final String title;
  final String image;
  final List<SubCategoryModel> subCategories;

  CategoryModel({
    required this.title,
    required this.image,
    required this.subCategories,
  });
}

class SubCategoryModel {
  final String title;
  final String image;

  SubCategoryModel({required this.title, required this.image});
}

List<CategoryModel> categories = [
  CategoryModel(
    title: "Veterinarians",
    image: ImagesApp.bannerImage,
    subCategories: [
      SubCategoryModel(title: "Pet Animals", image: ImagesApp.doctorImage),
      SubCategoryModel(title: "Large Animals", image: ImagesApp.doctorImage),
      SubCategoryModel(title: "Poultry", image: ImagesApp.doctorImage),
    ],
  ),
  CategoryModel(title: "Sheep", image: ImagesApp.logoImage, subCategories: []),
  CategoryModel(title: "Cattle", image: ImagesApp.logoImage, subCategories: []),
];
