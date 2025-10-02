class Bill {
  final int id;
  final int accountId;
  final int monthId;
  final String status;
  final double value;
  final DateTime dateToDue;
  final DateTime? datePaid;
  final String? paymentMethod;
  final bool notify;

  Bill({
    required this.id,
    required this.accountId,
    required this.monthId,
    required this.status,
    required this.value,
    required this.dateToDue,
    this.datePaid,
    this.paymentMethod,
    this.notify = true,
  });

  Bill copyWith({
    int? id,
    int? accountId,
    int? monthId,
    String? status,
    double? value,
    DateTime? dateToDue,
    DateTime? datePaid,
    String? paymentMethod,
    bool? notify,
  }) {
    return Bill(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      monthId: monthId ?? this.monthId,
      status: status ?? this.status,
      value: value ?? this.value,
      dateToDue: dateToDue ?? this.dateToDue,
      datePaid: datePaid ?? this.datePaid,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notify: notify ?? this.notify,
    );
  }
}
