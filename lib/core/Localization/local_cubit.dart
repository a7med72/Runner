import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/core/Localization/locale_service.dart';

class LocaleCubit extends Cubit<Locale> {
  final LocaleService _service;
  LocaleCubit(this._service) : super(const Locale('en')) {
    loadInitialLocale();
  }

  /// Load initial locale from locale service
  Future<void> loadInitialLocale() async {
    final locale = await _service.getInitialLocale();
    emit(locale);
  }

  /// Change locale and save it to locale service
  Future<void> changeLocale(Locale locale) async {
    await _service.saveLocale(locale);
    emit(locale);
  }

  void toggleLocale() {
    emit(state.languageCode == 'en' ? const Locale('ar') : const Locale('en'));
    _service.saveLocale(state);
  }
}
