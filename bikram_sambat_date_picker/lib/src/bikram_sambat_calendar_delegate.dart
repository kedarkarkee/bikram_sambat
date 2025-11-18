import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:bikram_sambat/bikram_sambat.dart';

/// Delegate for Bikram Sambat Calendar
class BikramSambatCalendarDelegate extends CalendarDelegate<BikramSambat> {
  const BikramSambatCalendarDelegate();

  @override
  BikramSambat now() => BikramSambat.now();

  @override
  BikramSambat dateOnly(BikramSambat date) =>
      BikramSambat(date.year, date.month, date.day);

  @override
  int monthDelta(BikramSambat startDate, BikramSambat endDate) {
    return (endDate.year - startDate.year) * 12 +
        endDate.month -
        startDate.month;
  }

  @override
  BikramSambat addMonthsToMonthDate(BikramSambat monthDate, int monthsToAdd) {
    return BikramSambat(monthDate.year, monthDate.month + monthsToAdd);
  }

  @override
  BikramSambat addDaysToDate(BikramSambat date, int days) {
    return BikramSambat(date.year, date.month, date.day + days);
  }

  @override
  int firstDayOffset(int year, int month, MaterialLocalizations localizations) {
    // BikramSambat weekday: 1=Sunday, 2=Monday, ..., 7=Saturday
    // Since we want Sunday as the first day (index 0), we just subtract 1
    return BikramSambat(year, month).weekday - 1;
  }

  @override
  int getDaysInMonth(int year, int month) =>
      BikramSambat(year, month).daysInMonth;

  @override
  BikramSambat getMonth(int year, int month) => BikramSambat(year, month);

  @override
  BikramSambat getDay(int year, int month, int day) =>
      BikramSambat(year, month, day);

  @override
  String formatMonthYear(
    BikramSambat date,
    MaterialLocalizations localizations,
  ) {
    return BSDateFormat.yMMMM(_getLanguage(localizations)).format(date);
  }

  @override
  String formatMediumDate(
    BikramSambat date,
    MaterialLocalizations localizations,
  ) {
    return BSDateFormat('EE, MMMM d', _getLanguage(localizations)).format(date);
  }

  @override
  String formatShortMonthDay(
    BikramSambat date,
    MaterialLocalizations localizations,
  ) {
    return BSDateFormat('MMMM d', _getLanguage(localizations)).format(date);
  }

  @override
  String formatShortDate(
    BikramSambat date,
    MaterialLocalizations localizations,
  ) {
    return BSDateFormat('MMMM d, y', _getLanguage(localizations)).format(date);
  }

  @override
  String formatFullDate(
    BikramSambat date,
    MaterialLocalizations localizations,
  ) {
    return BSDateFormat(
      'EEEE, MMMM d, y',
      _getLanguage(localizations),
    ).format(date);
  }

  @override
  String formatCompactDate(
    BikramSambat date,
    MaterialLocalizations localizations,
  ) {
    return BSDateFormat('yyyy-MM-dd').format(date);
  }

  @override
  BikramSambat? parseCompactDate(
    String? inputString,
    MaterialLocalizations localizations,
  ) {
    if (inputString == null) return null;
    return BikramSambat.tryParse(inputString);
  }

  @override
  String dateHelpText(MaterialLocalizations localizations) {
    return 'yyyy-MM-dd';
  }

  BSLanguage _getLanguage(MaterialLocalizations localizations) {
    return localizations is MaterialLocalizationNe
        ? BSLanguage.nepali
        : BSLanguage.english;
  }
}
