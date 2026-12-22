
import 'package:iconsax/iconsax.dart';

import 'event_category_model.dart';

class EventCategories {
  EventCategories._();

  static const List<EventCategoryModel> categories = [
    EventCategoryModel(
      id: 'all',
      nameAr: 'الكل',
      nameEn: 'All',
      icon: Iconsax.category,
      ),
    EventCategoryModel(
      id: 'birthday',
      nameAr: 'عيد ميلاد',
      nameEn: 'Birthday',
      icon: Iconsax.cake,
      lightImage: 'assets/images/categories/light/birthday.png',
      darkImage: 'assets/images/categories/dark/birthday.png',
    ),
    EventCategoryModel(
      id: 'sport',
      nameAr: 'رياضة',
      nameEn: 'Sport',
      icon: Iconsax.weight,
      lightImage: 'assets/images/categories/light/sport.png',
      darkImage: 'assets/images/categories/dark/sport.png',
    ),
    EventCategoryModel(
      id: 'meeting',
      nameAr: 'اجتماع',
      nameEn: 'Meeting',
      icon: Iconsax.people,
      lightImage: 'assets/images/categories/light/meeting.png',
      darkImage: 'assets/images/categories/dark/meeting.png',
    ),
    EventCategoryModel(
      id: 'exhibition',
      nameAr: 'معرض',
      nameEn: 'Exhibition',
      icon: Iconsax.gallery,
      lightImage: 'assets/images/categories/light/exhibition.png',
      darkImage: 'assets/images/categories/dark/exhibition.png',
    ),
    EventCategoryModel(
      id: 'book_club',
      nameAr: 'نادي الكتاب',
      nameEn: 'Book Club',
      icon: Iconsax.book_1,
      lightImage: 'assets/images/categories/light/book_club.png',
      darkImage: 'assets/images/categories/dark/book_club.png',
    ),
  ];
}
