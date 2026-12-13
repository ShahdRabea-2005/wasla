/// خطوات الرحلة (٦ خطوات زي ملف التصميم).
enum TripStep {
  agreed('اتفقنا'),
  heading('الكابتن في الطريق'),
  atPickup('وصل للتحميل'),
  started('الرحلة بدأت'),
  arrived('وصل للوجهة'),
  delivered('تم التسليم');

  const TripStep(this.label);

  final String label;
}

/// رحلة مؤكدة.
class Trip {
  const Trip({
    required this.id,
    required this.requestId,
    required this.offerId,
    required this.clientName,
    required this.captainName,
    required this.from,
    required this.to,
    required this.when,
    required this.price,
    this.step = TripStep.agreed,
  });

  final String id;
  final String requestId;
  final String offerId;
  final String clientName;
  final String captainName;
  final String from;
  final String to;
  final DateTime when;
  final int price;
  final TripStep step;

  Trip copyWith({TripStep? step}) {
    return Trip(
      id: id,
      requestId: requestId,
      offerId: offerId,
      clientName: clientName,
      captainName: captainName,
      from: from,
      to: to,
      when: when,
      price: price,
      step: step ?? this.step,
    );
  }
}
