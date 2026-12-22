import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/nav/app_nav.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/w_icon.dart';

/// جسم الشاشة الافتتاحية: شعار وصلة (الشاحنة + الكلمة) على خلفية Navy،
/// مع الشعار العربي والإنجليزي والوصف، وشريط تحميل رفيع بيمشي ٥ ثواني.
/// أول ما الشريط يخلص بيتحول لـ«اضغط للمتابعة» — ضغطة واحدة على الشاشة
/// بتفتح اختيار نوع الحساب (زي ما التصميم محدد: شريط ٥ ثواني وبعدها
/// اضغط للمتابعة).
///
/// مفيش ملف شعار جاهز في assets، فالتركيبة بتترسم بأيقونة الشاحنة من
/// مجموعة وصلة + اسم التطبيق من الثوابت — نفس عناصر الهوية
/// (Navy / Sky / Cairo) ومفيش أي لون أو مقاس مكتوب بالإيد خارج الثوابت.
class SplashContent extends StatefulWidget {
  const SplashContent({super.key});

  @override
  State<SplashContent> createState() => _SplashContentState();
}

class _SplashContentState extends State<SplashContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: AppConstants.splashMillis),
  )..addListener(() {
      if (mounted) setState(() {});
    });

  @override
  void initState() {
    super.initState();
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool get _loaded => _controller.isCompleted;

  void _continue() {
    if (!_loaded) return;
    // replace مش push: لو المستخدم داس رجوع من اختيار نوع الحساب ميرجعش
    // للافتتاحية تاني — دي أول شاشة في التطبيق.
    AppNav.replace(context, AppRoutes.accountType);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _continue,
      child: Container(
        color: AppColors.navy,
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      _BrandMark(progress: _controller.value),
                      const SizedBox(height: 18),
                      Text(
                        AppConstants.appName,
                        style: AppText.price.copyWith(
                          color: AppColors.white,
                          fontSize: 32,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppConstants.appNameLatin,
                        style: AppText.tag.copyWith(
                          color: AppColors.sky,
                          letterSpacing: 4,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        AppConstants.tagline,
                        textAlign: TextAlign.center,
                        style: AppText.body.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.pagePadding,
                ),
                child:
                    _LoadingBar(loaded: _loaded, progress: _controller.value),
              ),
              const SizedBox(height: 14),
              TextButton(
                onPressed: () {},
                child: Text(
                  'الشروط والأحكام',
                  style: AppText.hint.copyWith(
                    color: Colors.white70,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.sky,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

/// الشعار: أيقونة الشاحنة داخل دائرةSky، وحوالينها حلقة تقدم رفيعة.
class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 132,
      height: 132,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 2,
            color: AppColors.sky,
            backgroundColor: Colors.white10,
          ),
          Container(
            width: 104,
            height: 104,
            decoration: const BoxDecoration(
              color: AppColors.sky100,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: WaslaIcon('truck', size: 48, color: AppColors.sky),
            ),
          ),
        ],
      ),
    );
  }
}

/// شريط التحميل الرفيع: بيتعبّى خلال ٥ ثواني، وبعدها بيتحول لزر
/// «اضغط للمتابعة» على طول عرض الشاشة.
class _LoadingBar extends StatelessWidget {
  const _LoadingBar({required this.loaded, required this.progress});

  final bool loaded;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.pill),
          child: LinearProgressIndicator(
            value: loaded ? 1 : progress,
            minHeight: 4,
            backgroundColor: Colors.white10,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.sky),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          loaded ? 'اضغط للمتابعة' : 'جارِ التحميل…',
          style: AppText.hint.copyWith(
            color: loaded ? AppColors.sky : Colors.white70,
            fontWeight: loaded ? FontWeight.w700 : FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
