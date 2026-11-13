import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/country_data.dart';

class CountryCubit extends Cubit<CountryInfo> {
  CountryCubit() : super(CountryInfo.defaultCountry);

  void selectCountry(CountryInfo country) {
    emit(country);
  }
}

