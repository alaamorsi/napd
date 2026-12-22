import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nabd/core/colors/constant_colors.dart';
import 'package:nabd/core/images/constant_images.dart';
import 'package:nabd/core/styles/constant_dimens.dart';
import 'package:nabd/core/utls/app_motion.dart';
import 'package:nabd/features/home/presentation/view_models/services/ad_controller.dart';
import 'package:nabd/features/home/presentation/views/widgets/build_ad_slide.dart';

class BuildAdCard extends StatefulWidget {
  const BuildAdCard({super.key});

  @override
  State<BuildAdCard> createState() => _BuildAdCardState();
}

class _BuildAdCardState extends State<BuildAdCard> {
  late AdSliderController controller;

  final List<String> ads = [
    'استشر الأطباء مجانًا وأخبرهم بمشكلتك الصحية بسهولة',
    'لا تحتار بشأن صحتك، تواصل مع الأطباء واحصل على نصيحة فورية',
    'هل تحتاج إلى استشارة طبية؟\nاسأل طبيبك الآن مجانًا',
  ];

  final List<String> adsImages = [
    ConstantImages.ad1,
    ConstantImages.ad2,
    ConstantImages.ad3,
  ];

  @override
  void initState() {
    super.initState();
    controller = AdSliderController(ads: ads, adsImages: adsImages);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    controller.autoScroll = !AppMotion.isReduced(context);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textGrowth = MediaQuery.textScalerOf(context).scale(1) - 1;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ConstantDimens.page),
      child: ClipRRect(
        borderRadius: ConstantDimens.circular(ConstantDimens.radiusLarge),
        child: ColoredBox(
          color: ConstantColors.ink,
          child: SizedBox(
            height: 176.r + 190.r * textGrowth,
            child: Stack(
              children: [
                PageView.builder(
                  controller: controller.pageController,
                  onPageChanged:
                      (index) => controller.currentIndex.value = index,
                  itemCount: ads.length,
                  itemBuilder:
                      (context, index) => BuildAdSlide(
                        text: ads[index],
                        image: adsImages[index],
                      ),
                ),
                PositionedDirectional(
                  start: 20.r,
                  bottom: 18.r,
                  child: _Dots(controller: controller),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  final AdSliderController controller;
  const _Dots({required this.controller});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: controller.currentIndex,
      builder:
          (context, current, _) => Row(
            spacing: 5,
            children: [
              for (var i = 0; i < controller.ads.length; i++)
                AnimatedContainer(
                  duration: AppMotion.of(context, 250),
                  width: i == current ? 20 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3),
                    color:
                        i == current
                            ? ConstantColors.primaryColor
                            : Colors.white.withValues(alpha: 0.35),
                  ),
                ),
            ],
          ),
    );
  }
}
