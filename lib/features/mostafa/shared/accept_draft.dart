import 'package:flutter/foundation.dart';

import '../../../data/models/offer.dart';
import '../../../data/models/rating.dart';
import '../../../data/models/transport_request.dart';
import '../../../data/models/trip.dart';
import '../../../data/repositories/app_repositories.dart';

/// الكابتن اللي العميل هيقيّمه في شاشة ٢٫٨.
class RatingTarget {
  const RatingTarget({required this.captainName, required this.tripId});

  final String captainName;

  /// رقم الرحلة اللي التقييم بيتسجل عليها.
  final String tripId;
}

/// حالة مشتركة بين شاشات مصطفى التلاتة (عروض الكباتن ← تأكيد القبول ← التقييم).
///
/// زي `RequestDraft` بتاع طاهر و`OfferDraft` بتاع براء: حالة محلية جوه فولدر
/// مصطفى بس (مش في `lib/data/`)، والقراءة والكتابة الحقيقية بتعدي على
/// `AppRepositories`. الـ routes مفيهاش باراميترات، فالشاشات بتعرف الطلب والعرض
/// المختار من هنا.
class AcceptDraft extends ChangeNotifier {
  AcceptDraft._();

  /// نقطة واحدة توصل منها الشاشات التلاتة لنفس الحالة.
  static final AcceptDraft instance = AcceptDraft._();

  /// الطلب اللي العميل بيشوف عروضه.
  TransportRequest? request;

  /// العرض اللي العميل داس عليه «قبول العرض».
  Offer? offer;

  bool get hasSelection => request != null && offer != null;

  /// اختيار عرض قبل فتح ورقة التأكيد.
  void select(TransportRequest value, Offer chosen) {
    request = value;
    offer = chosen;
    notifyListeners();
  }

  void clear() {
    request = null;
    offer = null;
    notifyListeners();
  }

  /// قبول العرض المختار: العرض يبقى «مقبول»، وباقي العروض على نفس الطلب
  /// «مرفوض»، والطلب يبقى «مؤكد». بيرجع false لو مفيش عرض مختار.
  ///
  /// ملحوظة: `TripsRepository` مفيهوش `add`، فالرحلة نفسها مش بتتعمل هنا لحد ما
  /// مالك الداتا يضيفها.
  bool acceptSelected() {
    final TransportRequest? selectedRequest = request;
    final Offer? selectedOffer = offer;
    if (selectedRequest == null || selectedOffer == null) return false;

    for (final Offer item in AppRepositories.offers.forRequest(
      selectedRequest.id,
    )) {
      final OfferStatus status = item.id == selectedOffer.id
          ? OfferStatus.accepted
          : OfferStatus.lost;
      if (item.status != status) {
        AppRepositories.offers.update(item.copyWith(status: status));
      }
    }
    AppRepositories.requests.update(
      selectedRequest.copyWith(status: RequestStatus.confirmed),
    );

    request = AppRepositories.requests.byId(selectedRequest.id);
    offer = selectedOffer.copyWith(status: OfferStatus.accepted);
    notifyListeners();
    return true;
  }

  /// مين اللي هيتقيّم في شاشة ٢٫٨:
  /// ١. العرض اللي لسه متقبل من الشاشة اللي قبلها.
  /// ٢. لو الشاشة اتفتحت لوحدها: آخر رحلة اتسلمت من طلبات العميل.
  /// بيرجع null لو مفيش حد يتقيّم.
  RatingTarget? ratingTarget() {
    final Offer? accepted = offer;
    if (accepted != null && accepted.status == OfferStatus.accepted) {
      return RatingTarget(
        captainName: accepted.captainName,
        tripId: _tripIdFor(accepted.requestId) ?? accepted.requestId,
      );
    }

    final Set<String> myRequestIds = <String>{
      for (final TransportRequest item in AppRepositories.requests.mine())
        item.id,
    };
    for (final Trip trip in AppRepositories.trips.all()) {
      if (trip.step == TripStep.delivered &&
          myRequestIds.contains(trip.requestId)) {
        return RatingTarget(captainName: trip.captainName, tripId: trip.id);
      }
    }
    return null;
  }

  /// حفظ تقييم العميل للكابتن.
  void submitRating({
    required RatingTarget target,
    required int stars,
    required List<String> tags,
    String? comment,
  }) {
    final String trimmed = comment?.trim() ?? '';
    AppRepositories.ratings.add(
      Rating(
        id: 'rt${DateTime.now().millisecondsSinceEpoch}',
        tripId: target.tripId,
        fromRole: RatingRole.client,
        stars: stars,
        tags: tags,
        comment: trimmed.isEmpty ? null : trimmed,
        createdAt: DateTime.now(),
      ),
    );
  }

  String? _tripIdFor(String requestId) {
    for (final Trip trip in AppRepositories.trips.all()) {
      if (trip.requestId == requestId) return trip.id;
    }
    return null;
  }
}
