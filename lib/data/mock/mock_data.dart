import '../models/app_notification.dart';
import '../models/app_user.dart';
import '../models/captain.dart';
import '../models/geo_point.dart';
import '../models/offer.dart';
import '../models/rating.dart';
import '../models/transport_request.dart';
import '../models/trip.dart';
import '../models/vehicle_type.dart';

/// بيانات وهمية للتطوير فقط.
///
/// مفيش باك إند ولا Firebase في المشروع: كل الشاشات بتقرأ من هنا عن طريق
/// الـ repositories. لما الباك إند يجهز، بنستبدل الـ repository بواحد بيقرأ من الـ API
/// والشاشات مش بتتغير.
class MockData {
  const MockData._();

  static const AppUser user = AppUser(
    id: 'u1',
    name: 'سارة منصور',
    phone: '01012345678',
    address: 'مدينة السادات — الحي الثالث، عمارة ١٢',
    email: 'sara@example.com',
  );

  static const Captain captain = Captain(
    id: 'c1',
    name: 'أحمد سيد',
    phone: '01198765432',
    address: 'مدينة السادات — الحي الأول',
    email: 'ahmed@example.com',
    vehicle: VehicleType.jumbo,
    nationalId: '30101010101234',
    vehicleLicenseNo: '88421',
    vehicleModel: 'إيسوزو جامبو ٢٠١٩',
    status: CaptainStatus.verified,
    rating: 4.8,
    tripsCount: 132,
    online: true,
  );

  static const Captain captainPending = Captain(
    id: 'c2',
    name: 'محمود عبد الله',
    phone: '01234567890',
    address: 'مدينة السادات — المنطقة السابعة',
    vehicle: VehicleType.dababa,
    status: CaptainStatus.pending,
    rating: 4.5,
    tripsCount: 41,
  );

  static const GeoPoint pickup = GeoPoint(
    text: 'مدينة السادات — الحي الثالث',
    lat: 30.3685,
    lng: 30.5234,
  );

  static const GeoPoint dropoff = GeoPoint(
    text: 'مدينة السادات — المنطقة الصناعية',
    lat: 30.3912,
    lng: 30.5401,
  );

  /// طلبات العميل.
  static List<TransportRequest> get requests => <TransportRequest>[
    TransportRequest(
      id: 'r1',
      clientName: user.name,
      kind: RequestKind.now,
      vehicle: VehicleType.jumbo,
      pickup: pickup,
      dropoff: dropoff,
      when: DateTime.now().add(const Duration(hours: 2)),
      note: 'غرفة نوم + دولاب، الدور التالت ومفيش أسانسير.',
      status: RequestStatus.open,
      offersCount: 3,
    ),
    TransportRequest(
      id: 'r2',
      clientName: user.name,
      kind: RequestKind.scheduled,
      vehicle: VehicleType.dababa,
      pickup: dropoff,
      dropoff: pickup,
      when: DateTime.now().add(const Duration(days: 3)),
      status: RequestStatus.completed,
      offersCount: 1,
    ),
  ];

  /// الطلبات المفتوحة اللي الكابتن بيشوفها.
  static List<TransportRequest> get openRequests => <TransportRequest>[
    TransportRequest(
      id: 'r3',
      clientName: 'منى إبراهيم',
      kind: RequestKind.now,
      vehicle: VehicleType.jumbo,
      pickup: pickup,
      dropoff: dropoff,
      when: DateTime.now().add(const Duration(hours: 1)),
      note: 'عفش شقة كامل.',
      offersCount: 2,
    ),
    TransportRequest(
      id: 'r4',
      clientName: 'كريم فتحي',
      kind: RequestKind.scheduled,
      vehicle: VehicleType.dababa,
      pickup: dropoff,
      dropoff: pickup,
      when: DateTime.now().add(const Duration(days: 1)),
      offersCount: 0,
    ),
  ];

  /// العروض على الطلب r1.
  static List<Offer> get offers => <Offer>[
    const Offer(
      id: 'o1',
      requestId: 'r1',
      captainId: 'c1',
      captainName: 'أحمد سيد',
      captainRating: 4.8,
      price: 750,
      distanceKm: 2.6,
      etaMinutes: 6,
      note: 'أقرب واحد ليك.',
    ),
    const Offer(
      id: 'o2',
      requestId: 'r1',
      captainId: 'c3',
      captainName: 'مصطفى حسن',
      captainRating: 4.6,
      price: 690,
      distanceKm: 4.1,
      etaMinutes: 12,
    ),
    const Offer(
      id: 'o3',
      requestId: 'r1',
      captainId: 'c4',
      captainName: 'إبراهيم صابر',
      captainRating: 4.9,
      price: 820,
      distanceKm: 5.8,
      etaMinutes: 15,
    ),
  ];

  /// العروض اللي الكابتن بعتها.
  static List<Offer> get captainOffers => <Offer>[
    Offer(
      id: 'o4',
      requestId: 'r3',
      captainId: captain.id,
      captainName: captain.name,
      captainRating: captain.rating,
      price: 700,
      distanceKm: 3.2,
      etaMinutes: 9,
      status: OfferStatus.pending,
    ),
    Offer(
      id: 'o5',
      requestId: 'r4',
      captainId: captain.id,
      captainName: captain.name,
      captainRating: captain.rating,
      price: 950,
      distanceKm: 6.4,
      etaMinutes: 18,
      status: OfferStatus.lost,
    ),
  ];

  /// رحلات الكابتن.
  static List<Trip> get trips => <Trip>[
    Trip(
      id: 't1',
      requestId: 'r3',
      offerId: 'o4',
      clientName: 'منى إبراهيم',
      captainName: captain.name,
      from: pickup.text,
      to: dropoff.text,
      when: DateTime.now().add(const Duration(hours: 1)),
      price: 700,
      step: TripStep.heading,
    ),
    Trip(
      id: 't2',
      requestId: 'r2',
      offerId: 'o5',
      clientName: user.name,
      captainName: captain.name,
      from: dropoff.text,
      to: pickup.text,
      when: DateTime.now().subtract(const Duration(days: 2)),
      price: 950,
      step: TripStep.delivered,
    ),
  ];

  /// تقييمات الكابتن (اللي العملاء كتبوها عنه).
  static List<Rating> get ratings => <Rating>[
    Rating(
      id: 'rt1',
      tripId: 't2',
      fromRole: RatingRole.client,
      stars: 5,
      tags: <String>['ملتزم', 'سريع', 'مؤدب'],
      comment: 'وصل في المعاد وساعد في الترتيب.',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Rating(
      id: 'rt2',
      tripId: 't0',
      fromRole: RatingRole.client,
      stars: 4,
      tags: <String>['سعر مناسب'],
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
    ),
  ];

  static List<AppNotification> get notifications => <AppNotification>[
    AppNotification(
      id: 'n1',
      title: 'عرض جديد على طلبك',
      body: 'أحمد سيد قدّم عرض بـ ٧٥٠ ج.م.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
    AppNotification(
      id: 'n2',
      title: 'الكابتن في الطريق',
      body: 'الرحلة t1 بدأت، الكابتن يوصل خلال ٦ دقايق.',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      read: true,
    ),
  ];
}
