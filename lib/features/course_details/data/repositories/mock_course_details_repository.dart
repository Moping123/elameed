import '../models/course_contact_model.dart';
import '../models/course_details_model.dart';
import '../models/course_group_model.dart';
import 'course_details_repository.dart';

/// بيانات تجريبية لتطوير الواجهة قبل ربط الـ API الحقيقي.
class MockCourseDetailsRepository implements CourseDetailsRepository {
  @override
  Future<CourseDetailsModel> getCourseDetails(int courseId) async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    return const CourseDetailsModel(
      id: 1,
      title: 'ICDL',
      description:
          'رخصة القيادة الدولية لاستخدام الحاسوب (ICDL) تؤهلك لإتقان '
          'المهارات السبع الأساسية في الحاسوب، من ويندوز ووورد إلى '
          'الإنترنت وقواعد البيانات، مع شهادة معتمدة دولياً.',
      shortDesc: 'رخصة الحاسوب الدولية بمهاراتها السبع',
      price: 150000,
      durationText: 'شهرين',
      groups: [
        CourseGroupModel(
          id: 1,
          name: 'المجموعة الصباحية',
          startTime: '09:00:00',
          endTime: '11:00:00',
          days: 'السبت - الاثنين - الأربعاء',
        ),
        CourseGroupModel(
          id: 2,
          name: 'المجموعة المسائية',
          startTime: '12:00:00',
          endTime: '14:00:00',
          days: 'الأحد - الثلاثاء - الخميس',
        ),
      ],
      contacts: [
        CourseContactModel(
          id: 1,
          label: 'الإدارة',
          phone: '0912345678',
          type: ContactType.call,
        ),
        CourseContactModel(
          id: 2,
          label: 'واتساب',
          phone: '0912345678',
          type: ContactType.whatsapp,
        ),
      ],
    );
  }
}
