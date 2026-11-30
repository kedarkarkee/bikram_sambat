# Bikram Sambat Date Picker
 
A flutter package to show Bikram Sambat Date Picker and Date Range Picker
 
### Material Date Picker
 
`showBikramSambatDatePicker` will show Bikram Sambat Date Picker
 
```dart
final BikramSambat? date = await showBikramSambatDatePicker(
  context: context,
  initialDate: BikramSambat.now(),
  firstDate: BikramSambat(2000),
  lastDate: BikramSambat.now().add(Duration(days: 365)),
);
```
 
### Material Date Range Picker
 
`showBikramSambatDateRangePicker` will show Bikram Sambat Date Picker
 
```dart
final DateTimeRange<BikramSambat>? date = await showBikramSambatDateRangePicker(
  context: context,
  initialDateRange: _selectedDateRange,
  firstDate: BikramSambat(2000),
  lastDate: BikramSambat.now().add(Duration(days: 365)),
);
```
 
For more information on `BikramSambat` dates see [https://github.com/kedarkarkee/bikram_sambat/tree/main/bikram_sambat](https://github.com/kedarkarkee/bikram_sambat/tree/main/bikram_sambat_date_picker)
