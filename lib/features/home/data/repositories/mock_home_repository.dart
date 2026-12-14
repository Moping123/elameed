import '../models/banner_model.dart';
import '../models/course_model.dart';
import 'home_repository.dart';

/// بيانات تجريبية لتطوير الواجهات قبل جاهزية الـ API.
class MockHomeRepository implements HomeRepository {
  @override
  Future<List<BannerModel>> getBanners() async {
    await _fakeDelay();
    return const [
      BannerModel(
        id: 1,
        title: 'دفعة ICDL الجديدة',
        subtitle: 'التسجيل مفتوح الآن - المقاعد محدودة',
      ),
      BannerModel(
        id: 2,
        title: 'خصم خاص للمسجلين',
        subtitle: 'سجّل هذا الأسبوع واستفد من العرض',
      ),
      BannerModel(
        id: 3,
        title: 'كورس جديد قريباً',
        subtitle: 'ترقبوا الإعلان عن مواعيد الدفعة',
      ),
    ];
  }

  @override
  Future<List<CourseModel>> getCourses() async {
    await _fakeDelay();
    return const [
      CourseModel(
        id: 1,
        title: 'ICDL',
        shortDesc: 'رخصة الحاسوب الدولية بمهاراتها السبع',
        price: 150000,
        durationText: 'شهرين',
      ),
      CourseModel(
        id: 2,
        title: 'اللغة الإنجليزية',
        shortDesc: 'من المستوى المبتدئ حتى المتقدم',
        price: 100000,
        durationText: '3 أشهر',
      ),
      CourseModel(
        id: 3,
        title: 'المحاسبة',
        shortDesc: 'أساسيات المحاسبة والبرامج المحاسبية',
        price: 120000,
        durationText: '6 أسابيع',
      ),
      CourseModel(
        id: 4,
        title: 'التصميم الجرافيكي',
        shortDesc: 'فوتوشوب وإليستريتور من الصفر',
        price: 130000,
        durationText: 'شهرين',
      ),
    ];
  }

  Future<void> _fakeDelay() =>
      Future<void>.delayed(const Duration(milliseconds: 900));
}
