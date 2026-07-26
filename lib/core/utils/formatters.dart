/// 서비스 전역에서 쓰는 표시용 포매터.
/// intl 패키지 없이 동작하도록 최소 구현만 둔다.
class Formatters {
  Formatters._();

  static final RegExp _thousands = RegExp(r'(\d)(?=(\d{3})+$)');

  /// 1234567 -> "1,234,567"
  static String number(num value) {
    final bool negative = value < 0;
    final String digits = value.abs().round().toString();
    final String grouped =
        digits.replaceAllMapped(_thousands, (Match m) => '${m[1]},');
    return negative ? '-$grouped' : grouped;
  }

  /// 1234567 -> "1,234,567원"
  static String won(num value) => '${number(value)}원';

  /// DateTime -> "2024.05.12 (일)"
  static String dateWithWeekday(DateTime date) {
    const List<String> weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final String y = date.year.toString();
    final String m = date.month.toString().padLeft(2, '0');
    final String d = date.day.toString().padLeft(2, '0');
    return '$y.$m.$d (${weekdays[date.weekday - 1]})';
  }

  /// DateTime -> "2024.05.12"
  static String date(DateTime date) {
    final String m = date.month.toString().padLeft(2, '0');
    final String d = date.day.toString().padLeft(2, '0');
    return '${date.year}.$m.$d';
  }

  /// DateTime -> "2024년 5월"
  static String yearMonth(DateTime date) => '${date.year}년 ${date.month}월';

  /// 0.674 -> "67%"
  static String percent(double ratio) => '${(ratio * 100).round()}%';
}
