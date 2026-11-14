import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageCubit extends Cubit<String> {
  LanguageCubit() : super('es');

  void setLanguage(String lang) {
    if (state != lang) {
      emit(lang);
    }
  }

  void toggleLanguage() {
    emit(state == 'es' ? 'en' : 'es');
  }
}

