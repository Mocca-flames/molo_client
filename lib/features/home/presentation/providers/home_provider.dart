import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../config/constants/app_colors.dart';
import '../../domain/model/action_banner_model.dart';


final actionBannersProvider = Provider<List<ActionBannerModel>>((ref) {
  return [
    ActionBannerModel(
      title: "Get 20% Off Your Next Ride",
      subtitle: "Limited time offer",
      image: "assets/banner/discount.jpg",
      background: AppColors.primary.withValues(alpha: 0.12),
    ),
    ActionBannerModel(
      title: "Nearest Clinic Has Checkups",
      subtitle: "Book transport now",
      image: "assets/banner/clinic.jpg",
      background: AppColors.healthBlue.withValues(alpha: 0.12),
    ),
  ];
});
