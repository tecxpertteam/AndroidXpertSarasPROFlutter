import '../../../core/constants/storage_keys.dart';
import '../../../core/services/prefs_service.dart';
import '../domain/terminal_settings.dart';

/// Persists native `ActivityTerminalSettings` preference keys.
class TerminalSettingsStore {
  TerminalSettingsStore(this._prefs);

  final PrefsService _prefs;

  TerminalSettingsValues load() {
    return TerminalSettingsValues(
      weightBrand: _prefs.getString(StorageKeys.prefWeightBrand),
      weightBaud: _prefs.getString(StorageKeys.prefWeightBaud),
      weightDataBit: _prefs.getString(StorageKeys.prefWeightDataBit),
      weightParity: _prefs.getString(StorageKeys.prefWeightParity),
      weightStopBit: _prefs.getString(StorageKeys.prefWeightStopBit),
      milkBrand: _prefs.getString(StorageKeys.prefMilkAnalyzerBrand),
      milkBaud: _prefs.getString(StorageKeys.prefMilkAnalyzerBaud),
      milkDataBit: _prefs.getString(StorageKeys.prefMilkAnalyzerDataBit),
      milkParity: _prefs.getString(StorageKeys.prefMilkAnalyzerParity),
      milkStopBit: _prefs.getString(StorageKeys.prefMilkAnalyzerStopBit),
    );
  }

  Future<void> save(TerminalSettingsValues values) async {
    await _prefs.saveBool(StorageKeys.prefTerminalSettingsNew, true);
    await _prefs.save(
      StorageKeys.prefWeightBrand,
      values.weightBrand.toUpperCase(),
    );
    await _prefs.save(StorageKeys.prefWeightBaud, values.weightBaud);
    await _prefs.save(StorageKeys.prefWeightDataBit, values.weightDataBit);
    await _prefs.save(StorageKeys.prefWeightParity, values.weightParity);
    await _prefs.save(StorageKeys.prefWeightStopBit, values.weightStopBit);
    await _prefs.save(
      StorageKeys.prefMilkAnalyzerBrand,
      values.milkBrand.toUpperCase(),
    );
    await _prefs.save(StorageKeys.prefMilkAnalyzerBaud, values.milkBaud);
    await _prefs.save(StorageKeys.prefMilkAnalyzerDataBit, values.milkDataBit);
    await _prefs.save(StorageKeys.prefMilkAnalyzerParity, values.milkParity);
    await _prefs.save(StorageKeys.prefMilkAnalyzerStopBit, values.milkStopBit);
  }

  Future<void> reset() async {
    await _prefs.saveBool(StorageKeys.prefTerminalSettingsNew, false);
    const keys = [
      StorageKeys.prefWeightBrand,
      StorageKeys.prefWeightBaud,
      StorageKeys.prefWeightDataBit,
      StorageKeys.prefWeightParity,
      StorageKeys.prefWeightStopBit,
      StorageKeys.prefMilkAnalyzerBrand,
      StorageKeys.prefMilkAnalyzerBaud,
      StorageKeys.prefMilkAnalyzerDataBit,
      StorageKeys.prefMilkAnalyzerParity,
      StorageKeys.prefMilkAnalyzerStopBit,
    ];
    for (final key in keys) {
      await _prefs.save(key, null);
    }
  }
}
