class SavingPlan {
  final double targetAmount; // total tabungan yang ingin dicapai
  final int days;            // jumlah hari menabung
  final bool isWeekly;       // tabungan mingguan?

  SavingPlan({
    required this.targetAmount,
    required this.days,
    this.isWeekly = false,
  });

  double get perDay {
    if (days == 0) return 0;
    return targetAmount / days;
  }

  double get perWeek {
    if (days == 0) return 0;
    return targetAmount / (days / 7);
  }
}
